From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: 0.10.7 -> 0.11.5; stalwart-mail.webadmin: 0.1.20 -> 0.1.24
Date: Tue, 28 Jan 2025 16:13:08 +0000
Message-ID: <377252.rc1932462242@nixpkgs.nixlore.dev>
In-Reply-To: <377252.patch.36e8d9eb9628@nixpkgs.nixlore.dev>
References: <377252@nixpkgs.nixlore.dev> <377252.patch.36e8d9eb9628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377252#discussion_r1932462242
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-cli/package.nix b/pkgs/by-name/st/stalwart-cli/package.nix
> @@ -3,25 +3,33 @@
> [...]
> +    "stalwart-cli"
> +  ];
> +  cargoTestFlags = [
> +    "--package"
> +    "stalwart-cli"
> +  ];
> +
> +  postPatch = ''

Isn't that wrong on all crates, as all are showing 0.11.2 if I saw it correctly. That would lead the module so say 0.11.2 but our package as 0.11.3,.

Upstream claims that 0.11.3 is equals to 0.11.2 aside a docker build fix (which is possibly not need on our end at all), so IMHO we could also just stay on 0.11.2 (as PR title says anyways)

Or we might want to patch all crates then
