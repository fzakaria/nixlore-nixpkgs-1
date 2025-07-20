From: "kalvinarts" <kalvinarts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llama-cpp (with vulkanSupport = true)
Date: Sun, 20 Jul 2025 16:16:52 +0000
Message-ID: <409284.c3094628197@nixpkgs.nixlore.dev>
In-Reply-To: <409284@nixpkgs.nixlore.dev>
References: <409284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409284#issuecomment-3094628197
X-GitHub-Login: kalvinarts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an alternative the [official repo](https://github.com/ggml-org/llama.cpp) has a `flake.nix`. Just set it in your `inputs` like this:

```nix
llama-cpp = {
  url = "github:ggml-org/llama.cpp/b5896";
};
```

Then in your `environment.systemPakages` add:

```nix
inputs.llama-cpp.packages.x86_64-linux.vulkan
```

EDIT: Wasn't able to build the latest version but this one: `b5896` worked for me.
