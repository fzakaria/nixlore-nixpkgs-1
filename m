From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: remove dependency on`linuxPackages.nvidia_x11`, use `autoAddDriverRunpath` instead
Date: Sun, 30 Jun 2024 13:48:00 +0000
Message-ID: <323249.rc1660185172@nixpkgs.nixlore.dev>
In-Reply-To: <323249.rc1659792351@nixpkgs.nixlore.dev>
References: <323249@nixpkgs.nixlore.dev> <323249.rc1659792351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323249#discussion_r1660185172
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -118,16 +118,12 @@ let
> [...]
> -    rocmPath
> -  ] ++ lib.optionals enableCuda [
> -    linuxPackages.nvidia_x11
> -  ];
> -  wrapperOptions = builtins.concatStringsSep " " ([
> -    "--suffix LD_LIBRARY_PATH : '/run/opengl-driver/lib:${lib.makeLibraryPath runtimeLibs}'"
> +  wrapperOptions = [
> +    "--suffix LD_LIBRARY_PATH : '/run/opengl-driver/lib'"

Btw I'd be grateful if you could help me wrap this into a proper test. Right now I'm confused about ollama's api, with the driver issue addressed it still fails with:
```
llama_new_context_with_model: graph splits = 2
⠋ INFO [main] model loaded | tid="140737352847360" timestamp=1719755151
time=2024-06-30T13:45:51.840Z level=INFO source=server.go:599 msg="llama runner started in 0.91 seconds"
[GIN] 2024/06/30 - 13:45:51 | 200 |  1.071189722s |       127.0.0.1 | POST     "/api/generate"
[GIN] 2024/06/30 - 13:45:51 | 400 |       32.77µs |       127.0.0.1 | POST     "/api/chat"
Traceback (most recent call last):
  File "/build/.attr-1h44fmdnc6dwaj0f8gdbv6z0mrdzkgx9p7zjc2girsm2j4cbi4g2", line 43, in <module>
    r.raise_for_status()
  File "/nix/store/srfswwz4ma22cqjmydjb36l40ki0rmak-python3-3.11.9-env/lib/python3.11/site-packages/requests/models.py", line 1024, in raise_for_status
    raise HTTPError(http_error_msg, response=self)
requests.exceptions.HTTPError: 400 Client Error: Bad Request for url: http://127.0.0.1:11434/api/chat
```
...at https://gist.github.com/SomeoneSerge/8207f77c78e92e787d6d1114b01ae51c#file-llama-2-7b-nix-L108-L117
