From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] godot_4{,-mono}: 4.3-stable -> 4.4-stable
Date: Thu, 06 Mar 2025 14:27:03 +0000
Message-ID: <387031.c2704007039@nixpkgs.nixlore.dev>
In-Reply-To: <387031@nixpkgs.nixlore.dev>
References: <387031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387031#issuecomment-2704007039
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's really weird is changing --export-release to --export-debug in the buildPhase hook for the pixelorama package doesn't crash

Yeah, that's annoying.  It's not the .pck file either, because it doesn't crash if run with the debug binary or godot4 itself.  The export template executables don't seem to have symbols unfortunately, and haven't been able to track them down.

The first print that happens after the release build crashes is:

```
SCRIPT ERROR: Cannot call method 'set_item_text' on a null value.
          at: _update_file_menu_buttons (res://src/UI/TopMenuContainer/TopMenuContainer.gd:133)
```

Any chance godot disables null checks in release in such a way that it'll just SIGSEGV?
