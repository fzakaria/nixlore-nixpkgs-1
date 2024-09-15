From: "aktaboot" <aktaboot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: package from source
Date: Sun, 15 Sep 2024 13:36:35 +0000
Message-ID: <340829.c2351597731@nixpkgs.nixlore.dev>
In-Reply-To: <340829@nixpkgs.nixlore.dev>
References: <340829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340829#issuecomment-2351597731
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An other thing I think we can handle differently is the naming of the packages/modules:

We currently have in nixpkgs:
 - `services.mullvad-vpn` module that actually uses the `mullvad` package and launches `mullvad-daemon` from `mullvad`
 - the `mullvad` package which has the daemon and other cli tools.
 - `mullvad-vpn` which is gui of the mullvad vpn client, in binary appimage, the package also ships all the mullvad cli tools already in `mullvad`. the gui binary was named `mullvad-vpn`. 
 
 In this PR we changed the binary name to `mullvadvpn-gui` but the package name is still `mullvad-vpn`, yes it's a bit of a mess ...
 
 I propose to ultimately have this renaming:

 `mullvad -> mullvad-vpn` (which makes sense as the mullvad package is really the mullvadvpn-app as upstream calls it, and mullvad is just a name of an org/company/wtv).
 `mullvad-vpn` -> `mullvad-vpn-gui` which is just the gui client and now actually just ships the gui. I am not sure about the gui binary name though, we can either have it as `mullvad-vpn` like upstream, or change it to `mullvad-vpn-gui`
 
 The module name would remain the same and that would make sense.
 
 I guess I should open a separate issue for this ?
