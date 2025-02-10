From: "macaquinyho" <macaquinyho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freeipa: ipa-client-automount fails with No module named 'SSSDConfig'
Date: Mon, 10 Feb 2025 12:00:40 +0000
Message-ID: <380853.c2647783221@nixpkgs.nixlore.dev>
In-Reply-To: <380853@nixpkgs.nixlore.dev>
References: <380853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380853#issuecomment-2647783221
X-GitHub-Login: macaquinyho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to perform this manually adding a few lines to `/etc/nsswitch.conf` and `/etc/sssd/sssd.conf` by modifying the modules in nixpkgs, but it seems autofs doesn't look for the mounts.

I basically did all the equivalent steps of this guide but for NixOS: https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/6/html/deployment_guide/sssd-ldap-autofs#sssd-ldap-autofs

In theory autofs should look for the property `automount: sss` in `/etc/nsswitch.conf`, which I  populated.
https://docs.pagure.org/sssd.sssd/design_pages/autofs_integration.html#autofs-lookup-modules

Module modifications:
`ipa.nix`:
```diff
229a230
>       autofs_provider = ipa
233a235
>       ipa_automount_location = default
247c249
<       services = nss, sudo, pam, ssh, ifp
---
>       services = nss, sudo, pam, ssh, ifp, autofs
```
`nsswitch.nix`
```diff
28a29,40
>       automount = lib.mkOption {
>         type = lib.types.listOf lib.types.str;
>         description = ''
>           List of automount entries to configure in {file}`/etc/nsswitch.conf`.
>
>           Note that "files" is always prepended while "systemd" is appended if nscd is enabled.
>
>           This option only takes effect if nscd is enabled.
>         '';
>         default = [ ];
>       };
>
128a141
>       automount: ${lib.concatStringsSep " " config.system.nssDatabases.automount}
```
And set `system.nssDatabases.automount = [  "sss" ];`
