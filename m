From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gimp3-with-plugins: no plugins actually installed
Date: Mon, 28 Apr 2025 22:27:50 +0000
Message-ID: <402624.c2836887200@nixpkgs.nixlore.dev>
In-Reply-To: <402624@nixpkgs.nixlore.dev>
References: <402624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402624#issuecomment-2836887200
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are currently only two 3rd party plug-ins not marked as broken with GIMP 3:

```
nix-repl> gimp3-with-plugins.paths
[
  "/nix/store/lxxh9y3iz8mciq0fai7m4qd0in3wkbma-gimp-3.0.2"
  "/nix/store/3yxn4wly23p11426pj7gdnbcqm5kjna5-gmic-qt-gimp-3.5.0"
  "/nix/store/anirhfzck19l00a9psbbjkjd74iild80-gimp-plugin-Lightning"
]
```

However, the plug-in browser is supposed to print built-in plug-ins as well so this is a regression.

I can reproduce even with `gimp3` (without any 3rd party plug-ins).

The console output reveals an error that might be relevant:

```
(plugin-browser:293218): LibGimp-CRITICAL **: 00:26:04.948: gimp_procedure_run: assertion 'GIMP_IS_PROCEDURE (procedure)' failed

(plugin-browser:293218): LibGimpBase-CRITICAL **: 00:26:04.948: gimp_value_array_index: assertion 'value_array != NULL' failed

(plugin-browser:293218): GLib-GObject-CRITICAL **: 00:26:04.948: g_value_get_enum: assertion 'G_VALUE_HOLDS_ENUM (value)' failed

(plugin-browser:293218): LibGimpBase-CRITICAL **: 00:26:04.951: gimp_value_array_unref: assertion 'value_array != NULL' failed
```

Might be an issue with our packaging.
