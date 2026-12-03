From: "gregorburger" <gregorburger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: hardcode gsettings schemas
Date: Thu, 03 Dec 2026 08:25:31 +0000
Message-ID: <271037.c7372248358@nixpkgs.nixlore.dev>
In-Reply-To: <271037@nixpkgs.nixlore.dev>
References: <271037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271037#issuecomment-7372248358
X-GitHub-Login: gregorburger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I regenerated the patch for 3.24.52 with makeHardcodeGsettingsPatch and the mapping from this PR. It applies on top of the current gtk3 patches: [3.0-hardcode-gsettings.patch](https://github.com/user-attachments/files/35790661/3.0-hardcode-gsettings.patch)

I tested it on NixOS 26.11 with GNOME by swapping gtk3 system-wide with system.replaceDependencies. It fixes the file dialog crash of Qt apps that use the gtk3 platform theme, e.g. Qt Creator from #495741.

About the lookup order, I would keep the hardcoded path first. I put a FileChooser schema without show-type-column into XDG_DATA_DIRS, like one from an older GTK. Unpatched GTK aborts with does not contain a key named 'show-type-column', the same crash as someone posted in the Discourse thread. With this patch the dialog opens. The default-first patch from #507455 also fixes the crash without schemas, but with the old schema it still aborts.
