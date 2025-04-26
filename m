From: "Gabgobie" <Gabgobie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freeipa: passkey support missing
Date: Sat, 26 Apr 2025 18:56:46 +0000
Message-ID: <397347.c2832528598@nixpkgs.nixlore.dev>
In-Reply-To: <397347@nixpkgs.nixlore.dev>
References: <397347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397347#issuecomment-2832528598
X-GitHub-Login: Gabgobie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding to this, I think we likely need to dig a little deeper than just the `sssd-passkey` package.

I tried using passkey login on a handful of distributions now in my quest to get it to work. Specifically I tried

- NixOS
- Kali
- RockyLinux
- Fedora Workstation

among those, the only successful passkey login was on Fedora using Gnome, although I need to re-test Rocky after making the server-side changes to get Fedora in a working state. Every system can successfully login using the password.

Using GDM seems to be necessary. Under SDDM, my key is not even showing up (NitroKey 3A NFC).

I suppose we should either ask the FreeIPA/RedHat IDM team about the exact requirements for passkey login or look into the exact packages installed on Fedora workstation.

I'd also like to drop the link for the relevant documentation here since I originally linked the FreeIPA documentation which notes that the documentation efforts are mainly directed towards RH IDM and hold true for both products.

https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/9/html/managing_idm_users_groups_hosts_and_access_control_rules/assembly_enabling-passkey-authentication_managing-users-groups-hosts#prerequisites

The one package mentioned there is `fido2-tools`
