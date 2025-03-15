From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jamesdsp
Date: Sat, 15 Mar 2025 10:28:36 +0000
Message-ID: <389609.c2726424009@nixpkgs.nixlore.dev>
In-Reply-To: <389609@nixpkgs.nixlore.dev>
References: <389609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389609#issuecomment-2726424009
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to track down the build failure to https://github.com/NixOS/nixpkgs/pull/387599
For now you can add this overlay to make jamesdsp build:
```nix
nixpkgs.overlays = [
  (
    final: prev: {
      # https://github.com/wwmm/easyeffects/commit/38bef46bffdb535e2a70c3332719c557ff577e56
      jamesdsp = prev.jamesdsp.overrideAttrs {
        patchPhase = ''
          substituteInPlace src/audio/pipewire/PwPipelineManager.cpp \
            --replace-fail "pw_node_add_listener" "pw_proxy_add_object_listener" \
            --replace-fail "pw_link_add_listener" "pw_proxy_add_object_listener" \
            --replace-fail "pw_module_add_listener" "pw_proxy_add_object_listener" \
            --replace-fail "pw_client_add_listener" "pw_proxy_add_object_listener" \
            --replace-fail "pw_device_add_listener" "pw_proxy_add_object_listener"
        '';
      };
    }
  )
];

```
Edit: I patch jamesdsp instead of making it use old pipewire now
