From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipewire: is ffmpeg support necessary/useful?
Date: Wed, 14 Feb 2024 23:58:49 +0000
Message-ID: <288911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288911
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Hi, I maintain ffmpeg and we're currently in the situation that we need to break a dependency cycle between ffmpeg and pipewire which both depend on each other. The current solution is `ffmpeg -> SDL -> pipewire -> ffmpeg-headless`.

I've been wondering what exactly pipewire needs ffmpeg for though and the official docs weren't very helpful. Perhaps you know about it and could share some insights on that @Kranzes @K900.

If it's not really necessary, I think a better way to break the cycle would be to disable pipewire's ffmpeg support by default. Could users who need ffmpeg support still enable it through an override or is this part of the pipewire libraries baked into dependants?

cc @arthsmn @jopejoe1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288911
