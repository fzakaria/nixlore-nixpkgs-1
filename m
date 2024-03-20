From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ollama when specifying acceleration as rocm
Date: Wed, 20 Mar 2024 08:50:02 +0000
Message-ID: <297081.c2009053469@nixpkgs.nixlore.dev>
In-Reply-To: <297081@nixpkgs.nixlore.dev>
References: <297081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297081#issuecomment-2009053469
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build `Ollama` on #287846 gets us further and boils down to:
```
/build/source/llm/llama.cpp/ggml-cuda.cu:1084:28: error: no matching function for call to 'sinf'
    embed_data[j + half] = sinf(arg);
...
fatal error: too many errors emitted, stopping now [-ferror-limit=]
3 warnings and 20 errors generated when compiling for gfx1010.
```
If someone (@abysssol maybe?) can figure out how we can remove the cuda stuff that would be awesome.
