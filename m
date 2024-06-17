From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: respect boot java runtime settings
Date: Mon, 17 Jun 2024 18:56:11 +0000
Message-ID: <306712.c2174209813@nixpkgs.nixlore.dev>
In-Reply-To: <306712@nixpkgs.nixlore.dev>
References: <306712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306712#issuecomment-2174209813
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will this always override the boot JDK for all IDEs as long as you have one laying around in the correct directory? That seems like it could be rather problematic on updates? It also kinda goes against Nix's whole "Everything is deterministic/isolated/reproducible" thought?

The `*.jdk` and `*.vmoptions` files are user configuration files. They are created in JetBrain's configuration directory, which is normally located at `$HOME/.config/JetBrains`. For each IDE and each release, there will be a separate directory, hence there will be many such files. For example, this is what I currently have on my laptop:

```
$ ls ~/.config/JetBrains
CLion2023.2  DataGrip2023.3   GoLand2022.2        IntelliJIdea2023.2  IntelliJIdea2024.1.bak  MPS2023.3      PyCharm2024.1
CLion2023.3  DataGrip2024.1   IntelliJIdea2022.2  IntelliJIdea2023.3  MPS2022.3               PyCharm2022.2  WebStorm2022.2
CLion2024.1  DataSpell2023.3  IntelliJIdea2023.1  IntelliJIdea2024.1  MPS2023.2               PyCharm2023.3

$ find ~/.config/JetBrains -name '*.jdk'
/home/xgp/.config/JetBrains/MPS2023.2/mps.jdk
/home/xgp/.config/JetBrains/IntelliJIdea2023.3/idea.jdk
```

Here is an excerpt of the upstream script from Intellij 2024.1.3:

``` bash
if [ -z "$JRE" ] && [ -s "${CONFIG_HOME}/JetBrains/IntelliJIdea2024.1/idea.jdk" ]; then
  USER_JRE=$(cat "${CONFIG_HOME}/JetBrains/IntelliJIdea2024.1/idea.jdk")
  if [ -x "$USER_JRE/bin/java" ]; then
    JRE="$USER_JRE"
  fi
fi
```

It will load `*.jdk` for the user chosen JVM runtime. Similar logic exists for all other IDEs.

To answer your first question, no, not all configurations of all IDEs are overridden at the same time. If the user selects a different JVM for a specific release of an IDE, it will be overridden for this one until they change it or remove the customization. The configurations of other IDEs are untouched. Note that different releases of a single IDE use different configurations.

In the case of updates, the user has to reassess the situation and decide whether they want to apply another override to the new configuration.

Because the `*.jvm` and `*.vmoptions` files are user configurations instead of system files, to adhere to the philosophy of reproducibility, it is better to manage them with home manager. The primary goal of nixpkgs, on the other hand, should be to provide the mechanism.

> could we do something so that can work correctly instead

What this patch attempts to achieve is just this: to not set arbitrary values for the `*_JDK` variables in certain cases and let the upstream scripts decide which JVM to use.
