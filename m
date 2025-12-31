From: "Elias-Graf" <Elias-Graf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: mullvad-vpn: sync daemon and GUI
Date: Wed, 31 Dec 2025 09:45:37 +0000
Message-ID: <424929.c3701850448@nixpkgs.nixlore.dev>
In-Reply-To: <424929@nixpkgs.nixlore.dev>
References: <424929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424929#issuecomment-3701850448
X-GitHub-Login: Elias-Graf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, this breaks quite a few things. Because both `mullvad` and `mullvad-vpn` include the mullvad-cli (binary name: `mullvad`), the RPC seems to break.

Even querying the status of the daemon doesn't work:

https://github.com/user-attachments/assets/126ac887-b891-4a81-bdda-f4b30d745592

Yes, removing the `mullvad-vpn` package resolves the CLI issue, but now obviously the GUI application isn't installed anymore.

Workarounds are:

1. As suggested by @spacedome remove the `mullvad-vpn` package and use the CLI.
2. Downgrade the daemon, as the `mullvad-vpn` package seems to include the required components:
   ```
   services.mullvad-vpn = {
     enable = true;
     package = pkgs.mullvad-vpn;
   };
   ```
I am honestly not sure what the intention behind this packaging is. If it is to separate the GUI from the daemon, why does `mullvad-vpn` include all the other parts, breaking the CLI if there is a version mismatch? Why is it named "mullvad-vpn" if it's really just the GUI? Why have the possibility to have diverging versions at all if the gRPC call is not backwards compatible? If there should be separate packages, they should be built and distributed at the same time.

Tagging maintainers: @ymarkus @cole-h

---

PS: I _think_ there could also be a bug in Mullvad VPN itself. The `mullvad status` call seems to suggest that this configuration is supported:

https://github.com/user-attachments/assets/126ac887-b891-4a81-bdda-f4b30d745592

But I'm not really sure that this is what this means.
