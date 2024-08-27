From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender crash when using EEVEE renderer
Date: Tue, 27 Aug 2024 13:41:29 +0000
Message-ID: <337683.c2312599701@nixpkgs.nixlore.dev>
In-Reply-To: <337683@nixpkgs.nixlore.dev>
References: <337683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337683#issuecomment-2312599701
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce on Intel, AMD, or Nvidia GPUs, using Blender 4.2.1.

- Does only preview crash, or does rendering also crash?
- Try starting with `blender --factory-startup` (will ignore user config).
- Try rebooting if you haven’t since last nixpkgs update to rule out driver mismatch issues.
- Blender 4.2.1 will be in the next nixos-unstable update—that may fix; you can wait or try backporting the update to your config.
- “Failed to load cached shader binary” seems suspect, but reading the source it deletes the file that failed to load. It might be a symptom rather than a cause, though, or just unrelated.
