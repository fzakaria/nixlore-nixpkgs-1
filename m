From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: fix crashing when settings.json or state.json are read-only
Date: Thu, 26 Dec 2024 09:24:17 +0000
Message-ID: <368221.rc1897784850@nixpkgs.nixlore.dev>
In-Reply-To: <368221.rc1897682773@nixpkgs.nixlore.dev>
References: <368221@nixpkgs.nixlore.dev> <368221.rc1897682773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368221#discussion_r1897784850
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/fix_read_only_settings.patch b/pkgs/by-name/ve/vesktop/fix_read_only_settings.patch
> @@ -0,0 +1,17 @@
> [...]
> +     const store = new SettingsStore(settings);
> +     store.addGlobalChangeListener(o => {
> +-        mkdirSync(dirname(file), { recursive: true });
> +-        writeFileSync(file, JSON.stringify(o, null, 4));
> ++        try {
> ++            mkdirSync(dirname(file), { recursive: true });
> ++            writeFileSync(file, JSON.stringify(o, null, 4));
> ++        } catch {}

IMO we should still log this in cases where the user did not intend to have a read-only `settings.json`.

```suggestion
+        } catch (e) {
+            console.error("Nix: Failed to write settings.", e);
+        }
```
