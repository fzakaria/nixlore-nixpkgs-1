From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Thu, 17 Oct 2024 21:04:28 +0000
Message-ID: <349360.rc1805431627@nixpkgs.nixlore.dev>
In-Reply-To: <349360.r2376259821@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.r2376259821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1805431627
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/mk-cargo-vendor-deps-script.py b/pkgs/build-support/rust/mk-cargo-vendor-deps-script.py
> @@ -0,0 +1,223 @@
> [...]
> +
> +            dir_name = f"{pkg["name"]}-{pkg["version"]}"
> +            crate_out_dir = os.path.join(out_dir, dir_name)
> +            shutil.copytree(crate_tree, crate_out_dir)
> +            os.chmod(crate_out_dir, 0o755)
> +
> +            with open(os.path.join(crate_out_dir, ".cargo-checksum.json"), "w") as f:
> +                f.write('{"files":{},"package":null}')

This could be replaced by a call to `write_checksum_json`
