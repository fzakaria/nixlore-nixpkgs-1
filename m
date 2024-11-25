From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitstatus: trigger rebuild (avoid poisoned darwin entry)
Date: Mon, 25 Nov 2024 22:55:06 +0000
Message-ID: <359133.r2459795150@nixpkgs.nixlore.dev>
In-Reply-To: <359133@nixpkgs.nixlore.dev>
References: <359133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359133#pullrequestreview-2459795150
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

strange that the `lromakatv_libgit2.nix` build succeeded on hydra.

comparing the local-built `romkatv_libgit2.nix` it seems that (besides the unreproducible built output) the `propagated-build-inputs` seems to be wrong as it is missing the paths to libgit2.

```diff
--- result-dev/nix-support/propagated-build-inputs	1969-12-31 16:00:01.000000000 -0800
+++ local-built/result-dev/nix-support/propagated-build-inputs	1969-12-31 16:00:01.000000000 -0800
@@ -1 +1 @@
-/nix/store/5b7ddkjx3bp5yv3rf172dqp6f2957l2g-libiconv-107-dev 
\ No newline at end of file
+/nix/store/5b7ddkjx3bp5yv3rf172dqp6f2957l2g-libiconv-107-dev  /nix/store/sbrs050xq1vjxcbcji66rfl81njwdmrv-libgit2-1.8.4-lib /nix/store/hzzb6p3nxrkypcxkkha8a3qx4l3fa33j-libgit2-1.8.4
\ No newline at end of file
```

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
