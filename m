From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Request] (optional?) patch to disable grabbing file associations in Wine
Date: Wed, 18 Jun 2025 21:55:53 +0000
Message-ID: <417972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417972
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the biggest gripes I see people including myself have with Wine is that it loves grabbing your default file associations and changing them to whatever it wants, for example opening images in Wine Internet Explorer - And frequently *re-doing this* after you fix it. (I have gone as far as setting up xdg manually on my system via nix and it still manages to steal file associations.)

It turns out the solution is pretty simple to fix it: 

You remove -a from the `winemenubuilder` arguments.

Thus I would love to ask if you'd be willing to add either as a default, or an easy enable that will be built by Hydra (because lord knows Wine takes forever to compile) the attached patch. I have verified this works on my system against `pkgs.wineWowPackages.stable`. I don't *think* it will automatically effect older wine prefixes, but it should effect all future ones.

```
diff --git a/loader/wine.inf.in b/loader/wine.inf.in
index 8e6956b3e9f..261a16dc5b9 100644
--- a/loader/wine.inf.in
+++ b/loader/wine.inf.in
@@ -2587,7 +2587,7 @@ StartType=3
 ErrorControl=1
 
 [Services]
-HKLM,%CurrentVersion%\RunServices,"winemenubuilder",2,"%11%\winemenubuilder.exe -a -r"
+HKLM,%CurrentVersion%\RunServices,"winemenubuilder",2,"%11%\winemenubuilder.exe -r"
 HKLM,"System\CurrentControlSet\Services\Eventlog\Application",,16
 HKLM,"System\CurrentControlSet\Services\Eventlog\System","Sources",0x10000,""
```

(Tagging Maintainers according to search.nixos.org)
@avnik @bendlas @jmc-figueira @kira-bruneau @7c6f434c @reckenrode

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417972
