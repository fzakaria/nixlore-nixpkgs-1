From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama fails to run: read only file system
Date: Wed, 17 Apr 2024 01:18:55 +0000
Message-ID: <304531.c2060167056@nixpkgs.nixlore.dev>
In-Reply-To: <304531@nixpkgs.nixlore.dev>
References: <304531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304531#issuecomment-2060167056
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try manually renaming the file to see if you get the same error? If you still get the error, the problem is probably with your system config. If you don't get the error, the problem could be with the ollama binary, or with the service config.
``` sh
mv /mnt/nvme/ollama/models/blobs/sha256:04c54021011e980006d7b8cd0d441d53256f7b1cd5ea49271b134e0adbeb1008 /mnt/nvme/ollama/models/blobs/sha256-04c54021011e980006d7b8cd0d441d53256f7b1cd5ea49271b134e0adbeb1008
```
Maybe try it as root as well to see if there's a difference.
``` sh
sudo mv /mnt/nvme/ollama/models/blobs/sha256:04c54021011e980006d7b8cd0d441d53256f7b1cd5ea49271b134e0adbeb1008 /mnt/nvme/ollama/models/blobs/sha256-04c54021011e980006d7b8cd0d441d53256f7b1cd5ea49271b134e0adbeb1008
```

By the way, the reason it's trying to rename the files is due to a change in [release 0.1.30](https://github.com/ollama/ollama/releases/tag/v0.1.30).

> #### Important change
>
> For filesystem compatibility, Ollama has changed model data filenames to use `-` instead of `:`. This change will be applied automatically. If downgrading to 0.1.29 or lower from 0.1.30 (on Linux or macOS only) run:
>
> ``` sh
> find ~/.ollama/models/blobs -type f -exec bash -c 'mv "$0" "${0//-/:}"' {} \;
> ```
