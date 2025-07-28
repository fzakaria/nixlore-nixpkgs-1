From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysbar: init at 0-unstable-2026-08-12
Date: Mon, 28 Jul 2025 09:48:18 +0000
Message-ID: <422396.c3126432030@nixpkgs.nixlore.dev>
In-Reply-To: <422396@nixpkgs.nixlore.dev>
References: <422396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422396#issuecomment-3126432030
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So i'm trying sysbar on a vm (x86_64-linux) that ive setup the configs in `/usr/share/sys64/bar` but it just crashes. ![image](https://private-user-images.githubusercontent.com/75485262/463716658-e96d9e7d-fbb6-4ce5-b1a7-b9822d2acc68.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NTM2OTU5MjcsIm5iZiI6MTc1MzY5NTYyNywicGF0aCI6Ii83NTQ4NTI2Mi80NjM3MTY2NTgtZTk2ZDllN2QtZmJiNi00Y2U1LWIxYTctYjk4MjJkMmFjYzY4LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTA3MjglMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwNzI4VDA5NDAyN1omWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTkwMGMxMTczNTRlOGYwMWNmMDYwMzQxOTVlMWQ4NTdmNzlmNDIxMjQwNmM4N2VjNDllOThmMmJiNTlmZTFjNjAmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.EXIFil-1HulYHFkwzyZm0BaA5kQ4j55j6zpsLa1BbXE)
> 
> So I decided to try out a [flake](https://github.com/LMacrini/system64fumo-flakes) and that works fine. ![image](https://private-user-images.githubusercontent.com/75485262/463718822-74c348b2-8290-4aef-a31d-c7ac13ecd3a7.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NTM2OTU5MjcsIm5iZiI6MTc1MzY5NTYyNywicGF0aCI6Ii83NTQ4NTI2Mi80NjM3MTg4MjItNzRjMzQ4YjItODI5MC00YWVmLWEzMWQtYzdhYzEzZWNkM2E3LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTA3MjglMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwNzI4VDA5NDAyN1omWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTUzODliNzc1NTRmM2Q5OTM4OGYwMTYwMGE3Yjc5Yzg3ODJkNmQ4OTI4ODQ2NDIxY2Y3OWMyMjYyMTIxZTNhMGYmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.9qzpLMnPSpjpqd7Up1Uw5Son1Ab7X3sva09qA3R3_AQ)

@Prince527GitHub I'm assuming you are running `sysbar` on a foreign distro, is that correct?  Could you please try to use the per-user config in your `$HOME`?  I just pushed a commit, and I believe now it picks up the default config in `$out/usr/share`, so I don't think that's the problem.
