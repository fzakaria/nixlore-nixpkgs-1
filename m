From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: improve performance by processing items in parallel
Date: Fri, 17 Jan 2025 13:03:44 +0000
Message-ID: <371082.rc1920161156@nixpkgs.nixlore.dev>
In-Reply-To: <371082.patch.f702ebf5940b@nixpkgs.nixlore.dev>
References: <371082@nixpkgs.nixlore.dev> <371082.patch.f702ebf5940b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371082#discussion_r1920161156
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/binary-cache/make-binary-cache.py b/pkgs/build-support/binary-cache/make-binary-cache.py
> @@ -1,32 +1,30 @@
> [...]
>    xzFile = "nar/" + narInfoHash + ".nar.xz"
>    with open(xzFile, "w") as f:
>      subprocess.run("nix-store --dump %s | xz -c" % item["path"], stdout=f, shell=True)
>  
> -  fileHash = subprocess.run(["nix-hash", "--base32", "--type", "sha256", "--flat", xzFile], capture_output=True).stdout.decode().strip()
> +  fileHash = subprocess.run(
> +    ["nix-hash", "--base32", "--type", "sha256", "--flat", xzFile],
> +    capture_output=True

needs `check=True` also I think. See also the other `subprocess.run` calls.
