From: "abhillman" <abhillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incorrect Permissions for mediawiki Uploads
Date: Fri, 05 Jan 2024 05:06:28 +0000
Message-ID: <278842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278842
X-GitHub-Login: abhillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  services.mediawiki.enable = true;
  services.mediawiki.httpd.virtualHost.hostName = "...";
  services.mediawiki.httpd.virtualHost.adminAddr = "...";
  services.mediawiki.httpd.virtualHost.enableACME  = true;
  services.mediawiki.httpd.virtualHost.forceSSL = true;
  services.mediawiki.passwordFile = pkgs.writeText "password" "...";
  services.mediawiki.extraConfig = ''
    # Disable anonymous editing
    $wgGroupPermissions['*']['edit'] = false;

    # Disable account creation
    $wgGroupPermissions['*']['createaccount'] = false;

    # Disable reading by anonymous users
    $wgGroupPermissions['*']['read'] = false;
    
    # But allow them to read e.g., these pages:
    $wgWhitelistRead = [ "Main Page", "Help:Contents" ];
  '';
  services.mediawiki.database.type = "postgres";
```

The problem is that `httpd` runs as `wwwrun` but `/var/lib` is owned by `mediawiki`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278842
