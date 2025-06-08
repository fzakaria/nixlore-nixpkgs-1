From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradia: init at 1.4.3
Date: Sun, 08 Jun 2025 08:06:22 +0000
Message-ID: <414010.r2908246263@nixpkgs.nixlore.dev>
In-Reply-To: <414010@nixpkgs.nixlore.dev>
References: <414010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414010#pullrequestreview-2908246263
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Package works. Builds on `x86_64-linux` and `aarch64-linux`, as well as cross for both of those platforms.

On x86_64, both the native and cross builds work, supporting screenshots, clipboard and everything. I am honestly a bit surprised, usually these break hard outside flatpak on sway....

One thing i found: The "move" tool to move things you have drawn will spam the log with the following:
```
Traceback (most recent call last):
  File "/nix/store/3rw1qlb0dqwy0ybwzhffr1z62h7ns9h9-gradia-1.4.0/share/gradia/gradia/overlay/drawing_overlay.py", line 538, in _on_draw
    self._draw_selection_box(cr, scale)
  File "/nix/store/3rw1qlb0dqwy0ybwzhffr1z62h7ns9h9-gradia-1.4.0/share/gradia/gradia/overlay/drawing_overlay.py", line 194, in _draw_selection_box
    cr.set_source_rgba(*accent)
TypeError: Context.set_source_rgba() argument after * must be an iterable, not RGBA
```
However, this might well be an upstream bug, and it does seam to work.
Overall, lgtm!

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
