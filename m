From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: greatly reduce the chance of the bootloader script rendering the system unbootable
Date: Tue, 13 May 2025 07:43:37 +0000
Message-ID: <406537.rc2086145699@nixpkgs.nixlore.dev>
In-Reply-To: <406537.patch.e1e51a62de7e@nixpkgs.nixlore.dev>
References: <406537@nixpkgs.nixlore.dev> <406537.patch.e1e51a62de7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406537#discussion_r2086145699
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -203,7 +204,10 @@ def copy_file(from_path: str, to_path: str):
>      if not os.path.exists(dirname):
>          os.makedirs(dirname)
>  
> -    shutil.copyfile(from_path, to_path)
> +    shutil.copyfile(from_path, to_path + ".tmp")

I like the idea! But can't this lead to situations where
- the script stops after this line
- someone updates nixpkgs
- the new file has a new name (new_kernel.tmp)
- the old tmp file is never removed?
