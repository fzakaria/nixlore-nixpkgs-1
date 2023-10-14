From: "matrss" <matrss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: paperless: provide a way to set `PAPERLESS_SECRET_KEY` safely
Date: Sat, 14 Oct 2023 15:48:35 +0000
Message-ID: <261085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261085
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The paperless module does not provide a way to safely set `PAPERLESS_SECRET_KEY` (i.e. in a way that does not end up in the nix store, at least I couldn't think of any). Since paperless also does not support reading the key from a file something like sops-nix can't be used.

To make matters worse, paperless defaults to a hard-coded and publicly known secret key (as documented in https://docs.paperless-ngx.com/configuration/#PAPERLESS_SECRET_KEY). That means the only options are to set the value directly in the nix config and have it exposed in the nix store or use the default, which makes paperless insecure to open to the internet.

Since the documentation of the NixOS module does not mention the PAPERLESS_SECRET_KEY at all I'd imagine there might be a few unknowingly unsafe instances out there.

This is my understanding from reading the docs. If this is not an issue because of something I missed please correct me.

### Steps To Reproduce
Steps to reproduce the behavior:
1. setup paperless using the module
2. set PAPERLESS_SECRET_KEY
3. observe that it gets put into the systemd file directly

### Expected behavior
Having some way to specify this secret safely.

### Additional context
The best fix would be if paperless was able to read the secret from a file. There is a request to add that feature in https://github.com/paperless-ngx/paperless-ngx/discussions/614. Until then, it might be useful to address this issue in the NixOS module, if possible.

### Notify maintainers

@erikarvstedt @Flakebi

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261085
