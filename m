From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.testcontainers: 4.10.0 -> 4.11.0
Date: Mon, 16 Jun 2025 17:15:12 +0000
Message-ID: <417242.c2977412002@nixpkgs.nixlore.dev>
In-Reply-To: <417242@nixpkgs.nixlore.dev>
References: <417242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417242#issuecomment-2977412002
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We cannot check the import of `testcontainers.core.container` as it now yields:
> 
> ```
> docker.errors.DockerException: Error while fetching server API version: ('Connection aborted.', FileNotFoundError(2, 'No such file or directory')
> ```

This breaks a ton of other packages.
The change at cause is: https://github.com/testcontainers/testcontainers-python/compare/refs/tags/testcontainers-v4.10.0...testcontainers-v4.11.0#diff-912f322d131a17c2dff522b341ad5604a0886399b9ccdbbd87a11423e9dab359

I wonder what we can do to prevent it from trying to open the socket.
