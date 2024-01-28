From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documenso cannot be started on NixOS
Date: Sun, 28 Jan 2024 19:37:01 +0000
Message-ID: <284354.c1913699984@nixpkgs.nixlore.dev>
In-Reply-To: <284354@nixpkgs.nixlore.dev>
References: <284354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284354#issuecomment-1913699984
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey, thank you for your work on this!
Just to give you some context on nixpkgs.
It's common to not set environment variables on the binary itself since those are a setting.
What usually happens is that the binary should be built properly and then a service is created where the proper environment variables are set to run it correctly. The binary itself should be independent of any settings so that anyone can later set them as they please.
if you want an example of a service where this is exactly what is done (just setting the environment variables to run a node js service), you can grep the following line
```
      systemd.services.lemmy-ui = {
```
lemmy-ui is an example of just that.
