From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] jetbrains.plugins: fix darwin builds
Date: Sat, 03 May 2025 15:16:08 +0000
Message-ID: <384811.c2848669508@nixpkgs.nixlore.dev>
In-Reply-To: <384811@nixpkgs.nixlore.dev>
References: <384811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384811#issuecomment-2848669508
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada This PR broke plugins with only one JAR file in them. You changed
```
        do
          pluginfiles=$(ls $plugin);
          if [ $(echo $pluginfiles | wc -l) -eq 1 ] && echo $pluginfiles | grep -E "\.jar" 1> /dev/null; then
            # if the plugin contains a single jar file, link it directly into the plugins folder
            ln -s "$plugin/$(echo $pluginfiles | head -1)" $out/${rootDir}/plugins/
          else
            # otherwise link the plugin directory itself
            ln -s "$plugin" -t $out/${rootDir}/plugins/
          fi
        done
```

into

```
            for plugin in "''${pluginArray[@]}"; do
              pluginfiles=($plugin)
              if [[ "$plugin" == *.jar ]]; then
                # if the plugin contains a single jar file, link it directly into the plugins folder
                ln -s "$plugin" $out/${rootDir}/plugins/
              else
                # otherwise link the plugin directory itself
                ln -s "$plugin" -t $out/${rootDir}/plugins/
              fi
            done
```

Was this change required for MacOS compatibility? Checking if "$plugin" is a JAR file makes no sense, it is the directory containing the output files of the plugin.
