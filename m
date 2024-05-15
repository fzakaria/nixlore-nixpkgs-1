From: "EzekielEnns" <EzekielEnns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tools to update ssl ca break
Date: Wed, 15 May 2024 15:19:38 +0000
Message-ID: <311976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311976
X-GitHub-Login: EzekielEnns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I don't know to classify this as a bug or a feature request, all I know is it sucks for my day job.
There is no way for tools to update ssl certs pragmatically, commands like `update-ca-certificates` are not on the 
system this causes things like `mkcert --install` to break and makes it really hard to practically get dev certs up and running
as you have to set them up differently then any other OS

### Expected behaviour
The expected behaviour would be to have access to `update-ca-certificates` and enable tools to modify the trust.
Also, maybe use this issues as a way to talk about how to deal with dev ssl certs better on NixOS for new people 

### Additional context
Yes, you can use add these certs to `security.pki.certificates` or `security.pki.certificateFiles`
to add the certs to your ca, but this process is not ideal for local dev environments, not to mention it forces your config to either be impure or for you to copy and paste the cert in. 

### Metadata
```console
This path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/c52g9afwz53mx23qc1spw5kpz4wrlnva-nix-info
copying path '/nix/store/c52g9afwz53mx23qc1spw5kpz4wrlnva-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.90, NixOS, 23.11 (Tapir), 23.11.20240506.27c1399`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - channels(ezekiel): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

let me know if I have to move this, thank you to anyone who responds

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311976
