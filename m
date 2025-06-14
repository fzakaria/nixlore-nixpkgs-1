From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] interstellar: init at 0.9.3
Date: Sat, 14 Jun 2025 17:08:43 +0000
Message-ID: <416560.rc2147029972@nixpkgs.nixlore.dev>
In-Reply-To: <416560.patch.8bcfa8361c7e@nixpkgs.nixlore.dev>
References: <416560@nixpkgs.nixlore.dev> <416560.patch.8bcfa8361c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416560#discussion_r2147029972
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interstellar/package.nix b/pkgs/by-name/in/interstellar/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +    # TODO - improve jq to find the entry with a map() or select() rather than specifying 
> +    # the second to last entry with [-2]
> +    preBuild = ''
> +        mkdir -p .dart_tool/flutter_gen
> +        cp pubspec.yaml .dart_tool/flutter_gen/pubspec.yaml
> +        cd .dart_tool/
> +        mv package_config.json orig.package_config.json
> +        jq '.packages[-2] |= {"name": "interstellar", "rootUri": "../", "packageUri": "lib/", "languageVersion": "3.7"}' orig.package_config.json > package_config.json

when I don't edit the 'interstellar' package entry in package_config.json and add the 'languageVersion' I get errors like:
```
[SEVERE] json_serializable on lib/src/controller/filter_list.dart:                                                                                                                              
                                                                                                                                                                                                
Null check operator used on a null value                                                                                                                                                        
package:json_serializable/src/check_dependencies.dart 61:57  _validatePubspec
package:json_serializable/src/check_dependencies.dart 144:7  _OncePerBuild.run
package:json_serializable/src/check_dependencies.dart 26:3   pubspecHasRightVersion
package:json_serializable/src/json_part_builder.dart 62:9    _UnifiedGenerator.generate
package:source_gen/src/builder.dart 368:23                   _generate
dart:async                                                   Stream.toList.<fn>
package:source_gen/src/builder.dart 115:9                    _Builder._generateForLibrary
package:source_gen/src/builder.dart 107:5                    _Builder.build
```
I tracked it down to the package_config.json having this:
```
    {
      "name": "interstellar",
      "rootUri": "../",
      "packageUri": "lib/"
    },
```
I have not figured out where that comes from though. Something in the buildDartApplication is adding the 'interstellar' entry, but not a languageVersion. So this is the workaround I figured out.

This is hacky for sure, and if you know a better way I am happy to adjust.
