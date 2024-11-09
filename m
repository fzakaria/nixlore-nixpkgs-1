From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw3: added vulkan support
Date: Sat, 09 Nov 2024 20:55:41 +0000
Message-ID: <354761.c2466457296@nixpkgs.nixlore.dev>
In-Reply-To: <354761@nixpkgs.nixlore.dev>
References: <354761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354761#issuecomment-2466457296
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to confirm this by building the following derivation in the root of my local clone:
```nix
with import ./. { };
stdenv.mkDerivation {
  name = "foo";

  buildInputs = [
    glfw3
    vulkan-headers
  ];

  dontUnpack = true;

  installPhase = ''
    mkdir -p $out/bin

    cat > foo.c << EOF
    #define GLFW_INCLUDE_VULKAN

    #include <GLFW/glfw3.h>
    #include <stdio.h>

    int main() {
      glfwInit();
      if (glfwVulkanSupported() == GLFW_FALSE) {
        fprintf(stderr, "vulkan not supported\n");
        return 1;
      }
      return 0;
    }
    EOF

    $CC $CFLAGS foo.c -lglfw -o $out/bin/foo
  '';
}
```
