From: "AlexLJordan" <AlexLJordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify failed to start
Date: Sun, 21 Jul 2024 14:08:23 +0000
Message-ID: <316216.c2241624081@nixpkgs.nixlore.dev>
In-Reply-To: <316216@nixpkgs.nixlore.dev>
References: <316216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316216#issuecomment-2241624081
X-GitHub-Login: AlexLJordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do not see anything indicating a crash. Do you see anything in the journal? Could you get a stack trace? What nix-shell are you running it in? What desktop environment do you use?
> […](#)
> On Fri, 31 May 2024, 19:53 Arik Rahman, ***@***.***> wrote: Crashes system after starting from terminal, also, spicetify-cli does not work with spotify correctly. — Reply to this email directly, view it on GitHub <[#316216 (comment)](https://github.com/NixOS/nixpkgs/issues/316216#issuecomment-2142727442)>, or unsubscribe <https://github.com/notifications/unsubscribe-auth/AAFMEY5YEXBL624ABWTEQG3ZFC2LBAVCNFSM6AAAAABITFQZMWVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDCNBSG4ZDONBUGI> . You are receiving this because you were mentioned.Message ID: ***@***.***>

I ran `strace spotify` here:
[spotify-strace.log](https://github.com/user-attachments/files/16324714/spotify-strace.log)

I ran the command, waited for a window to appear and waited a little; there've been a lot of these lines:
```
poll([{fd=20, events=POLLIN}, {fd=35, events=POLLIN}, {fd=36, events=POLLIN}], 3, 0) = 0 (Timeout)
recvmsg(36, {msg_namelen=0}, 0)         = -1 EAGAIN (Resource temporarily unavailable)
```
Then I moved my mouse over the window a couple times, which made it print a lot more of those.
At the end I used the close button of the spotify window.

Does anyone know what this could mean?
