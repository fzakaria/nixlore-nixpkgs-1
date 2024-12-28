From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayjay: init at 5
Date: Sat, 28 Dec 2024 18:05:48 +0000
Message-ID: <368427.r2524772265@nixpkgs.nixlore.dev>
In-Reply-To: <368427@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427#pullrequestreview-2524772265
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I just tried building this. It looks like you've gotten bit by the fact that fixed-output derivations are cached, since right now the fetcher is failing:

```log
error: builder for '/nix/store/skv4a9hircqwm1gz9n5hbix9yrqf28mc-Grayjay.Desktop-3.drv' failed with exit code 1;
       last 16 log lines:
       > exporting https://gitlab.futo.org/videostreaming/Grayjay.Desktop (rev 3) into /nix/store/wx65wpm8l63clbv2l0v141kxfrpz8ahf-Grayjay.Desktop-3
       > Git LFS initialized.
       > Initialized empty Git repository in /nix/store/wx65wpm8l63clbv2l0v141kxfrpz8ahf-Grayjay.Desktop-3/.git/
       > warning: redirecting to https://gitlab.futo.org/videostreaming/Grayjay.Desktop.git/
       > warning: redirecting to https://gitlab.futo.org/videostreaming/Grayjay.Desktop.git/
       > remote: Enumerating objects: 1051, done.
       > remote: Counting objects: 100% (1051/1051), done.
       > remote: Compressing objects: 100% (881/881), done.
       > remote: Total 1051 (delta 124), reused 1037 (delta 120), pack-reused 0 (from 0)
       > Receiving objects: 100% (1051/1051), 146.37 MiB | 6.77 MiB/s, done.
       > Resolving deltas: 100% (124/124), done.
       > From https://gitlab.futo.org/videostreaming/Grayjay.Desktop
       >  * tag               3          -> FETCH_HEAD
       > fatal: Not a valid object name 3
       > Unrecognized git object type:
       > Unable to checkout 3 from https://gitlab.futo.org/videostreaming/Grayjay.Desktop.
       For full logs, run 'nix log /nix/store/skv4a9hircqwm1gz9n5hbix9yrqf28mc-Grayjay.Desktop-3.drv'.
error: 1 dependencies of derivation '/nix/store/z590gqz5gbnlrdznvy2vcxigm5dlzcfa-grayjay-3.drv' failed to build
```
