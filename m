From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lychee: 0.18.1 -> 0.19.1
Date: Thu, 17 Jul 2025 13:41:59 +0000
Message-ID: <423986.rc2213387375@nixpkgs.nixlore.dev>
In-Reply-To: <423986.rc2213305197@nixpkgs.nixlore.dev>
References: <423986@nixpkgs.nixlore.dev> <423986.rc2213305197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423986#discussion_r2213387375
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lychee/package.nix b/pkgs/by-name/ly/lychee/package.nix
> @@ -38,6 +38,7 @@ rustPlatform.buildRustPackage rec {
>      # "error reading DNS system conf: No such file or directory (os error 2)" } }
>      "--skip=archive::wayback::tests::wayback_suggestion"
>      "--skip=archive::wayback::tests::wayback_suggestion_unknown_url"

@thomas-zahner I tried to remove these three skips, but got the following errors:

```
       > ---- archive::wayback::tests::wayback_suggestion_real_unknown stdout ----
       > Error: reqwest::Error { kind: Request, url: "https://archive.org/wayback/available?url=https://github.com/mre/idiomatic-rust-doesnt-exist-man", source: hyper_util::client::legacy::Error(Connect, ConnectError("dns error", Custom { kind: Uncategorized, error: "failed to lookup address information: Temporary failure in name resolution" })) }
       >
       > ---- archive::wayback::tests::wayback_api_no_breaking_changes stdout ----
       > Error: reqwest::Error { kind: Request, url: "https://archive.org/help/wayback_api.php", source: hyper_util::client::legacy::Error(Connect, ConnectError("dns error", Custom { kind: Uncategorized, error: "failed to lookup address information: Temporary failure in name resolution" })) }
```

So the change we could do is:

```diff
diff --git a/pkgs/by-name/ly/lychee/package.nix b/pkgs/by-name/ly/lychee/package.nix
index 38c0ac3e7f47..a2b54b4155a0 100644
--- a/pkgs/by-name/ly/lychee/package.nix
+++ b/pkgs/by-name/ly/lychee/package.nix
@@ -36,8 +36,7 @@ rustPlatform.buildRustPackage rec {
   checkFlags = [
     #  Network errors for all of these tests
     # "error reading DNS system conf: No such file or directory (os error 2)" } }
-    "--skip=archive::wayback::tests::wayback_suggestion"
-    "--skip=archive::wayback::tests::wayback_suggestion_unknown_url"
+    "--skip=archive::wayback::tests::wayback_suggestion_real_unknown"
     "--skip=archive::wayback::tests::wayback_api_no_breaking_changes"
     "--skip=cli::test_dont_dump_data_uris_by_default"
     "--skip=cli::test_dump_data_uris_in_verbose_mode"
```
