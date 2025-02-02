From: "linuxissuper" <linuxissuper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt-panel-profiles: init at 1.1
Date: Sun, 02 Feb 2025 12:50:50 +0000
Message-ID: <368665.rc1938484646@nixpkgs.nixlore.dev>
In-Reply-To: <368665.rc1915564487@nixpkgs.nixlore.dev>
References: <368665@nixpkgs.nixlore.dev> <368665.rc1915564487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368665#discussion_r1938484646
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lx/lxqt-panel-profiles/package.nix b/pkgs/by-name/lx/lxqt-panel-profiles/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  mypython = python3Packages.python.withPackages (ps: [
> +    ps.pyqt6
> +  ]);
> +
> +  postPatch = ''
> +    substituteInPlace usr/bin/lxqt-panel-profiles \
> +    --replace-fail "/bin/bash" "${bash}/bin/bash" \
> +    --replace-fail 'cp -r /usr/share/lxqt-panel-profiles/layouts $XDG_DATA_HOME/lxqt-panel-profiles' 'cp -r /usr/share/lxqt-panel-profiles/layouts $XDG_DATA_HOME/lxqt-panel-profiles; chmod -R u+w,g+w $XDG_DATA_HOME/lxqt-panel-profiles;' \

without the permission adjustments, I get the following on the first start:
```
mkdir: cannot create directory ‘/home/m/.local/share/lxqt-panel-profiles/layouts/Backup-m/’: Permission denied
cp: cannot create regular file '/home/m/.local/share/lxqt-panel-profiles/layouts/Backup-m/': Not a directory
Assets directory not found: /usr/share/lxqt/themes/system
```
  
and above all, I cannot save layouts  
![image](https://github.com/user-attachments/assets/95ec4344-e241-4016-8b50-809546302abc)
  
it copies the files from repo  
https://codeberg.org/MrReplikant/lxqt-panel-profiles/src/branch/master/usr/share/lxqt-panel-profiles
  
but I don't know why the write permissions are missing  
and I also don't how I could explain this all nicely in a comment :D  
  
I'm open for suggestions/help
