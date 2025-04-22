From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xremap: init at 0.10.10
Date: Tue, 22 Apr 2025 12:21:10 +0000
Message-ID: <383512.rc2053999843@nixpkgs.nixlore.dev>
In-Reply-To: <383512.rc2053905255@nixpkgs.nixlore.dev>
References: <383512@nixpkgs.nixlore.dev> <383512.rc2053905255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383512#discussion_r2053999843
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xremap/package.nix b/pkgs/by-name/xr/xremap/package.nix
> @@ -0,0 +1,48 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkg-config,
> +  x11Support ? false,

We cant since there is an improper conditional compilation logic in the code:  
https://github.com/xremap/xremap/blob/dc7b1453a3cc481e885b44221adb968c2946e605/src/client/mod.rs#L66-L85  
```rust
#[cfg(feature = "gnome")]
mod gnome_client;
#[cfg(feature = "gnome")]
pub fn build_client() -> WMClient {
    WMClient::new("GNOME", Box::new(gnome_client::GnomeClient::new()))
}

#[cfg(feature = "kde")]
mod kde_client;
#[cfg(feature = "kde")]
pub fn build_client() -> WMClient {
    WMClient::new("KDE", Box::new(kde_client::KdeClient::new()))
}

#[cfg(feature = "hypr")]
mod hypr_client;
#[cfg(feature = "hypr")]
pub fn build_client() -> WMClient {
    WMClient::new("Hypr", Box::new(hypr_client::HyprlandClient::new()))
}
```

if you enable all you get an error
```bash
error: builder for '/nix/store/z0k9l5aw9k40mx1c7rcvvxp7p7sxh876-xremap-0.10.10.drv' failed with exit code 101;
       last 25 log lines:
       >
       > error[E0428]: the name `build_client` is defined multiple times
       >   --> src/client/mod.rs:90:1
       >    |
       > 69 | pub fn build_client() -> WMClient {
       >    | --------------------------------- previous definition of the value `build_client` here
        ....
```
