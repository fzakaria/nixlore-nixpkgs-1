From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: don't break code signing on macOS
Date: Mon, 02 Jun 2025 21:31:46 +0000
Message-ID: <410404.c2932585114@nixpkgs.nixlore.dev>
In-Reply-To: <410404@nixpkgs.nixlore.dev>
References: <410404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410404#issuecomment-2932585114
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround for the issue with the wrapper seems to be:

```diff
diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index f2e7b430f825..46fd519390e1 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -457,6 +457,7 @@ let
             # Suffix the executable with -old, because -wrapped might already be used by the old wrapper.
             oldExe="$executablePrefix/.${applicationName}"-old
             mv "$executablePath" "$oldExe"
+            strip -S $oldExe
           fi
         ''
         + lib.optionalString (!isDarwin) ''
```

Since AFAIU it will strip the signature from the now-renamed binary. I assume this will break the plugins that require a signature like 1pass, but at least it starts. What do you think?
