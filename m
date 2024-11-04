From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: new nixos-rebuild switch hang forever
Date: Mon, 04 Nov 2024 14:55:27 +0000
Message-ID: <353450.c2454930878@nixpkgs.nixlore.dev>
In-Reply-To: <353450@nixpkgs.nixlore.dev>
References: <353450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353450#issuecomment-2454930878
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you rollback to the previous working generation, disable the switch-ng, and rebuild on the same nixpkgs revision, then once again test if it hangs in the new generation?

Well, I reached conclusion too soon. On second try with the old perl switch, it stuck and hang on perl implementation as well..

```
building the system configuration...
evaluation warning: The Perl implementation of switch-to-configuration will be deprecated
                    and removed in the 25.05 release of NixOS. Please migrate to the
                    newer implementation by removing `system.switch.enableNg = false`
                    from your configuration. If you are unable to migrate due to any
                    issues with the new implementation, please create an issue and tag
                    the maintainers of `switch-to-configuration-ng`.
activating the configuration...
sops-install-secrets: Imported /etc/ssh/ssh_host_ed25519_key as age key with fingerprint xxx
setting up /etc...
sops-install-secrets: Imported /etc/ssh/ssh_host_ed25519_key as age key with fingerprint xxx
Setting up sops templates...
reloading user units for me...
restarting sysinit-reactivation.target
reloading the following units: dbus-broker.service
restarting the following units: home-manager-me.service, polkit.service
```
