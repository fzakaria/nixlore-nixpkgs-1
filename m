From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Tue, 03 Sep 2024 15:23:46 +0000
Message-ID: <336983.rc1742262697@nixpkgs.nixlore.dev>
In-Reply-To: <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev> <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#discussion_r1742262697
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/dm-verity.nix b/nixos/modules/system/boot/systemd/dm-verity.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +      # The additional targets and store paths allow users to integrate verity-protected devices
> +      # through the systemd tooling.
> +      systemd = {
> +        additionalUpstreamUnits = [
> +          "veritysetup-pre.target"
> +          "veritysetup.target"
> +          "remote-veritysetup.target"

https://github.com/systemd/systemd/blob/main/units/remote-veritysetup.target

Referred to in the [`create_veritytab_device`](https://github.com/systemd/systemd/blob/49e54aaa18f2dc8c26be0202e112c938325c9da2/src/veritysetup/veritysetup-generator.c#L306-L436) function.
