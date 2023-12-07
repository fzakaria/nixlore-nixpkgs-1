From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitkraken: 9.9.2 -> 9.10.0
Date: Thu, 07 Dec 2023 06:37:48 +0000
Message-ID: <272139.c1844757179@nixpkgs.nixlore.dev>
In-Reply-To: <272139@nixpkgs.nixlore.dev>
References: <272139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272139#issuecomment-1844757179
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok that did the trick, thank you very much. How is it that the same commands didn’t work in the `installPhase`? I didn’t find anything relevant in nixpkgs documentation.
> 
> While this is working, I’m not sure it’s a good idea to patch the git binary to use the one from nixpkgs, since in the UI the version stated is wrong:
> 
> ![Screenshot from 2023-12-07 07-28-44](https://private-user-images.githubusercontent.com/8753998/288656484-bfea163c-c856-4750-85dd-5e1066af1bd3.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTEiLCJleHAiOjE3MDE5MzEyNjUsIm5iZiI6MTcwMTkzMDk2NSwicGF0aCI6Ii84NzUzOTk4LzI4ODY1NjQ4NC1iZmVhMTYzYy1jODU2LTQ3NTAtODVkZC01ZTEwNjZhZjFiZDMucG5nP1gtQW16LUFsZ29yaXRobT1BV1M0LUhNQUMtU0hBMjU2JlgtQW16LUNyZWRlbnRpYWw9QUtJQUlXTkpZQVg0Q1NWRUg1M0ElMkYyMDIzMTIwNyUyRnVzLWVhc3QtMSUyRnMzJTJGYXdzNF9yZXF1ZXN0JlgtQW16LURhdGU9MjAyMzEyMDdUMDYzNjA1WiZYLUFtei1FeHBpcmVzPTMwMCZYLUFtei1TaWduYXR1cmU9Yjg4NzQ5NTJmMTRkZThhMjMwMGJkNzk4NTA5NTlkZmU0OWQxY2MwNTY1MTdkNzUyYmU5MzI0YmEzZjFkNDhhYyZYLUFtei1TaWduZWRIZWFkZXJzPWhvc3QmYWN0b3JfaWQ9MCZrZXlfaWQ9MCZyZXBvX2lkPTAifQ.ZNj5ON0UppOyD8WgJZg789fIwLNi22VouYX7nZSY_fs)
> 
> ```
> /nix/store/z2h6ndg9sh9v0ni0j0821w6q8wb8hmff-gitkraken-9.10.0/share/gitkraken/resources/app.asar.unpacked/git/bin/git --version  
> git version 2.42.0
> ```
> 
> One way that I think we could do that is to force the bundled `git` binary version to be the same as the one stated in the UI. I think it might be something hardcoded in code by Gitkraken developers. What do you think?

I think version mismatch is better than not working git out of the box.
I think it should also be possible to patch what is displayed in that dropdown

as per installPhase vs postPatch, same permissions apply to both. hence `rm -rf`
