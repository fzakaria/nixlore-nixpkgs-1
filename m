From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: k9s 0.29.1 on aarch64-darwin
Date: Tue, 19 Dec 2023 06:33:59 +0000
Message-ID: <275336.c1862201106@nixpkgs.nixlore.dev>
In-Reply-To: <275336@nixpkgs.nixlore.dev>
References: <275336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275336#issuecomment-1862201106
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I don`t remember seeing status for Darwin machines on PR, as it takes a little bit of time, returning to the PR ofborg raises checksum errors: https://github.com/NixOS/nixpkgs/pull/272735/checks?check_run_id=19454953035

Could you please try `proxyVendor = true;`  on `pkgs/applications/networking/cluster/k9s/default.nix`?

```
diff --git a/pkgs/applications/networking/cluster/k9s/default.nix b/pkgs/applications/networking/cluster/k9s/default.nix
index 4c10d4c243b4..cc8b488e2a94 100644
--- a/pkgs/applications/networking/cluster/k9s/default.nix
+++ b/pkgs/applications/networking/cluster/k9s/default.nix
@@ -22,6 +22,8 @@ buildGoModule rec {

   vendorHash = "sha256-Wn/9vIyw99BudhhTnoN81Np70VInV6uo7Sru64nhPgk=";

+  proxyVendor = true;
+
   # TODO investigate why some config tests are failing
   doCheck = !(stdenv.isDarwin && stdenv.isAarch64);
   # Required to workaround test check error:
   ```

If I remember correctly, this helps if the code is generating platform specific hashs.

Also, if you can, trying to bring back tests (which do not run for darwin/aarch64) would be cool, as I do not have either available as HW to test.
