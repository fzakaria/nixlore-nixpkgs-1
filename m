From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: refactor json.load() logic for better error message
Date: Sun, 27 Jul 2025 11:05:13 +0000
Message-ID: <421916.rc2233914096@nixpkgs.nixlore.dev>
In-Reply-To: <421916.rc2231962327@nixpkgs.nixlore.dev>
References: <421916@nixpkgs.nixlore.dev> <421916.rc2231962327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421916#discussion_r2233914096
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -116,10 +116,15 @@ def write_loader_conf(profile: str | None, generation: int, specialisation: str
>  
>  def get_bootspec(profile: str | None, generation: int) -> BootSpec:
>      system_directory = system_dir(profile, generation, None)
> -    boot_json_path = os.path.realpath("%s/%s" % (system_directory, "boot.json"))
> +    boot_json_path = os.path.join("%s/%s" % (system_directory, "boot.json"))

Oops, good catch
