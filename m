From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: l2tp strongswan with networkmanager not working
Date: Mon, 20 Jan 2025 18:01:39 +0000
Message-ID: <375352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375352
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 
> Previously I always used this workaround:
> ```nix
> { config, pkgs, ... }: {
>   # snip --
>     networking = {
>     hostName = "replace-hostname";
>     networkmanager = {
>       enable = true;
>       enableStrongSwan = true;
>       plugins = with pkgs; [ networkmanager-l2tp ];
>     };
>   };
> 
>   # ! fix l2tp vpn:
>   # ! see: https://github.com/NixOS/nixpkgs/issues/64965#issuecomment-741920446
>   services.strongswan = {
>     enable = true;
>     secrets = [
>       "ipsec.d/ipsec.nm-l2tp.secrets"
>     ];
>   };
>   # snip --
> }
> ```
> 
> 
> The problem is that regardless of whether you use workaround or not, l2tp cannot be started
> 
> ```console
> journalctl -u NetworkManager.service
> 
> Jan 19 00:23:12 laptop nm-l2tp-service[3364]: nm-l2tp-service (version 1.20.20) starting...
> Jan 19 00:23:12 laptop nm-l2tp-service[3364]: Check port 1701
> Jan 19 00:23:12 laptop nm-l2tp-service[3364]: /nix/store/3ypdyj4ccphx7j9gfgiznp7p8rh0k5hk-strongswan-5.9.14/bin/ipsec status > /dev/null 2>&1
> Jan 19 00:23:12 laptop nm-l2tp-service[3364]: /nix/store/3ypdyj4ccphx7j9gfgiznp7p8rh0k5hk-strongswan-5.9.14/bin/ipsec start  --conf /var/run/nm-l2tp-9cfdc8e4-fd91-4f98-b705-b8b03eed3b34/ipsec.conf --debug
> Jan 19 00:23:12 laptop NetworkManager[3384]: no files found matching '/etc/strongswan.conf'
> Jan 19 00:23:12 laptop NetworkManager[3384]: abort initialization due to invalid configuration
> Jan 19 00:23:13 laptop NetworkManager[3384]: Starting strongSwan 5.9.14 IPsec [starter]...
> Jan 19 00:23:13 laptop NetworkManager[3384]: Loading config setup
> Jan 19 00:23:13 laptop NetworkManager[3384]: Loading conn '9cfdc8e4-fd91-4f98-b705-b8b03eed3b34'
> Jan 19 00:23:13 laptop ipsec_starter[3384]: Starting strongSwan 5.9.14 IPsec [starter]...
> Jan 19 00:23:13 laptop ipsec_starter[3384]: Loading config setup
> Jan 19 00:23:13 laptop ipsec_starter[3384]: Loading conn '9cfdc8e4-fd91-4f98-b705-b8b03eed3b34'
> Jan 19 00:23:13 laptop ipsec_starter[3387]: Attempting to start charon...
> Jan 19 00:23:13 laptop ipsec_starter[3387]: child 3388 (charon) has quit (exit code 64)
> Jan 19 00:23:13 laptop ipsec_starter[3387]: 
> Jan 19 00:23:13 laptop ipsec_starter[3387]: charon has quit: integrity test of libstrongswan failed
> Jan 19 00:23:13 laptop ipsec_starter[3387]: charon refused to be started
> Jan 19 00:23:13 laptop ipsec_starter[3387]: ipsec starter stopped
> Jan 19 00:23:18 laptop nm-l2tp-service[3364]: /nix/store/3ypdyj4ccphx7j9gfgiznp7p8rh0k5hk-strongswan-5.9.14/bin/ipsec up 9cfdc8e4-fd91-4f98-b705-b8b03eed3b34
> Jan 19 00:23:18 laptop NetworkManager[3410]: Stopping strongSwan IPsec failed: starter is not running
> Jan 19 00:23:18 laptop nm-l2tp-service[3364]: Could not establish IPsec connection.
> Jan 19 00:23:18 laptop nm-l2tp-service[3364]: g_dbus_method_invocation_take_error: assertion 'error != NULL' failed
> ```
> 
> 
> The first thing I thought of was:
> ```console
> Jan 19 00:23:12 laptop NetworkManager[3384]: no files found matching '/etc/strongswan.conf'
> ```
> 
> And indeed, if you create an empty file, l2tp works
> ```console
> sudo touch /etc/strongswan.conf
> ```
> I can't understand what this is connected with. Strongswan derivation does not contain this file.
> 
> ```console
>  nix-shell -p nix-info --run "nix-info -m"
>  - system: `"x86_64-linux"`
>  - host os: `Linux 6.6.71, NixOS, 25.05 (Warbler), 25.05.20250113.9abb87b`
>  - multi-user?: `yes`
>  - sandbox: `yes`
>  - version: `nix-env (Nix) 2.24.11`
>  - channels(root): `"nixos"`
>  - nixpkgs: `/nix/store/7hw19rbs6p20l2gxbf13la04pcs2znmz-source`
> 
> ```
>  

 _Originally posted by @MOIS3Y in [#217628](https://github.com/NixOS/nixpkgs/issues/217628#issuecomment-2599766714)_


I did `  environment.etc."strongswan.conf".text = "";` to fix it locally

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375352
