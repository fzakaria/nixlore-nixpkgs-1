From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srs: init at 5.0-r2
Date: Mon, 08 Apr 2024 18:41:38 +0000
Message-ID: <302611.c2043429847@nixpkgs.nixlore.dev>
In-Reply-To: <302611@nixpkgs.nixlore.dev>
References: <302611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302611#issuecomment-2043429847
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is a little strange and asks for a folder structure to run the program, does it makes sense that I add this helper tool srs-setup?

Basically it creates the directory from where you can run the software. @oluceps
```
 setup-script = writeShellScript "srs-setup" ''
          config_folder=$1
          if [ -z $config_folder ]; then
            config_folder=srs_default
          fi
          mkdir -p $config_folder
          cp -r @out@/conf $config_folder/conf 
          cp -r @out@/objs $config_folder/objs
          cp -r @out@/etc $config_folder/etc
          ln -s @out@/bin/srs $config_folder/srs
          chmod -R +w $config_folder
        ''; 
  in
    ''
      makeWrapper $out/objs/srs $out/bin/srs
      sed -e "s^@out@^$out^g" < ${setup-script} > $out/bin/srs-setup
      chmod +x $out/bin/srs-setup
    '';
```
