From: "jeschmidt" <jeschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sieve (dovecot/pigeonhole) script fails after updating
Date: Wed, 07 Feb 2024 01:23:46 +0000
Message-ID: <286859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286859
X-GitHub-Login: jeschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Without changing configuration, I ran nixos-rebuild switch --update on my mail server.  Note: I am using the nixos-unstable channel.

Most of my 'sieve' configuration was done using services.dovecot2.extraConfig as there wasn't much native nix config for it, which seems to have changed recently.  I had a very basic configuration:

```
      service managesieve-login {
        inet_listener sieve {
          port = 4190
        }
      }
      service managesieve {
      }
      protocol lda {
        mail_plugins = $mail_plugins sieve
      }
      protocol lmtp {
        mail_plugins = $mail_plugins sieve
      }
      protocol sieve {
      }
      plugin {
        sieve = file:~/sieve;active=~/.dovecot.sieve
      }
```

And the sieve script itself is very basic also, just moving mail into subfolders based on From address.  I won't paste the script for now (it's named "fromfilter" in the below log) but I can if requested.  Here's the error I get in .dovecot.sieve.log when every new mail arrives:

```
sieve: info: started log at 2024-02-06 17:03:33 -0800.
fromfilter: line 5: error: require command: unknown Sieve capability `fileinto'.
fromfilter: line 18: error: unknown command 'fileinto' (only reported once at first occurrence).
fromfilter: error: validation failed.
```

Which is weird because 'fileinto' is a basic capability of sieve and not a plugin or extension.


### Expected behavior
Expected sieve protocol to function as it did previously with the same configuration

### Notify maintainers
@2xsaiko I think this might have to do with your recent changes to dovecot.nix?


### Metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 24.05 (Uakari), 24.05pre580425.faf912b08657`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(jschmidt): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286859
