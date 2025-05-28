From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-gallery-app: 3.1.0 -> 3.1.1
Date: Wed, 28 May 2025 20:54:20 +0000
Message-ID: <407191.c2917588248@nixpkgs.nixlore.dev>
In-Reply-To: <407191@nixpkgs.nixlore.dev>
References: <407191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407191#issuecomment-2917588248
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce OCR getting stuck in the MP4 test on my weak ARM laptop:
```
machine: OCR result: Photos

© 0

o

Photos

N

An error has occurred

attempting to load media

Ce!

= ] 1]

Photos

HE™ N
```
(I wish we had a convenient way of getting OCR to spit out the results that doesn't involve hacking it in each time or replicating `wait_for_text`, but I *really* don't have the energy to submit a change like that myself and deal with "please, refactor the testing library and move all OCR stuff into a separate module" requests…)

We're running into this error again:

https://github.com/NixOS/nixpkgs/blob/7c43f080a7f28b2774f3b3f43234ca11661bf334/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix#L67-L69
```
machine # [  637.043383] dbus-daemon[1402]: [session uid=0 pid=1400] Activating service name='com.lomiri.Thumbnailer' requested by ':1.0' (uid=0 pid=1395 comm="lomiri-gallery-app")
machine # [  639.167572] com.lomiri.Thumbnailer[1417]: thumbnailer-service: [05:53:58.580] Initializing
machine # [  641.862828] com.lomiri.Thumbnailer[1417]: thumbnailer-service: [05:54:01.274] cache version update from 0 to 2
machine # [  641.878971] com.lomiri.Thumbnailer[1417]: thumbnailer-service: [05:54:01.297] cleared all caches
machine # [  642.046194] dbus-daemon[1402]: [session uid=0 pid=1400] Successfully activated service 'com.lomiri.Thumbnailer'
machine # [  642.091292] com.lomiri.Thumbnailer[1417]: thumbnailer-service: [05:54:01.541] image cache:     0 entries, 0 bytes, hit rate 0.00 (0/0), avg hit run 0.00, avg miss run 0.00
machine # [  642.105954] com.lomiri.Thumbnailer[1417]: thumbnailer-service: [05:54:01.548] thumbnail cache: 0 entries, 0 bytes, hit rate 0.00 (0/0), avg hit run 0.00, avg miss run 0.00
machine # [  642.118444] com.lomiri.Thumbnailer[1417]: thumbnailer-service: [05:54:01.549] failure cache:   0 entries, 0 bytes, hit rate 0.00 (0/0), avg hit run 0.00, avg miss run 0.00

[...]

machine # [  714.825887] com.lomiri.Thumbnailer[1417]: thumbnailer-service: [05:55:14.225] Critical: LocalThumbnailRequest::fetch(): ImageExtractor::read(): /nix/store/gd0q06whsngagqg8xj7jy04f8dmhx2sa-lomiri-thumbnailer-3.0.4/libexec/lomiri-thumbnailer/vs-thumb (pid 1429) did not return after 20000 milliseconds
machine # [  714.925108] com.lomiri.Thumbnailer[1417]: thumbnailer-service: [05:55:14.364] Warning: "Handler::createFinished(): could not get thumbnail for thumbnail: FD 26 (152,152): ERROR"
machine # [  714.978743] com.lomiri.Thumbnailer[1417]: thumbnailer-service: [05:55:14.416] "thumbnail: FD 26 (152,152): 21.586208 [q: 0.000178, d: 20.902140] sec (ERROR)"
machine # Thumbnailer: RequestImpl::dbusCallFinished(): D-Bus error: Handler::createFinished(): could not get thumbnail for thumbnail: FD 26 (152,152): ERROR
```
I've added something silly: We can spin up the thumbnailer service and issue a thumbnail request ourselves, instead of waiting for the application to do it during its initialisation - and dealing with the additional concurrent load of that.

On my laptop, by adding load during the initial thumbnailing attempt, this can handle thumbnailing failures due to *temporary* drops in performance:
```
machine: waiting for success: touch '/root/Videos/output.MP4' && env XDG_RUNTIME_DIR=/run/user/0 gdbus call -e -d com.lomiri.Thumbnailer -o /com/lomiri/Thumbnailer -m com.lomiri.Thumbnailer.GetThumbnail '/root/Videos/output.MP4' '@(ii) (500,500)'
machine # [   96.263941] thumbnailer-service[1143]: thumbnailer-service: [20:40:12.247] Critical: LocalThumbnailRequest::fetch(): ImageExtractor::read(): /nix/store/gd0q06whsngagqg8xj7jy04f8dmhx2sa-lomiri-thumbnailer-3.0.4/libexec/lomiri-thumbnailer/vs-thumb (pid 1166) did not return after 20000 milliseconds
machine # [   96.300462] thumbnailer-service[1143]: thumbnailer-service: [20:40:12.287] Warning: "Handler::createFinished(): could not get thumbnail for thumbnail: /root/Videos/output.MP4 (500,500): ERROR"
machine # Error: GDBus.Error:com.lomiri.Thumbnailer.Error.Failed: Handler::createFinished(): could not get thumbnail for thumbnail: /root/Videos/output.MP4 (500,500): ERROR
machine # [   96.345957] thumbnailer-service[1143]: thumbnailer-service: [20:40:12.330] "thumbnail: /root/Videos/output.MP4 (500,500): 20.215183 [q: 0.000003, d: 20.003084] sec (ERROR)"
machine # [  117.656517] thumbnailer-service[1143]: thumbnailer-service: [20:40:33.638] "thumbnail: /root/Videos/output.MP4 (500,500): 18.987578 [q: 0.000003, d: 18.767857] sec (MISS)"
machine: (finished: waiting for success: touch '/root/Videos/output.MP4' && env XDG_RUNTIME_DIR=/run/user/0 gdbus call -e -d com.lomiri.Thumbnailer -o /com/lomiri/Thumbnailer -m com.lomiri.Thumbnailer.GetThumbnail '/root/Videos/output.MP4' '@(ii) (500,500)', in 42.35 seconds)
```
…but if the OfBorg aarch64-linux turns out to just be too low-power to ever complete this before reaching the timeout, then I'll just consider fixing OfBorg for this test *a lost cause*, and move on to other concerns.
