From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kanidm: Inconsistent declaration of admin socket path
Date: Wed, 21 May 2025 06:02:26 +0000
Message-ID: <408875.c2896704159@nixpkgs.nixlore.dev>
In-Reply-To: <408875@nixpkgs.nixlore.dev>
References: <408875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408875#issuecomment-2896704159
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also don't really understand the `BindPaths = [ "/run/kanidmd:/run/kanidmd" ]`. The directory should exist anyways since it's the `RuntimeDirectory`, and it should be bound automatically:

> [These options](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=)  imply BindPaths= for the specified paths.

It makes more sense as done for the PAM daemon where the directory is mapped into `/var/run`.
