From: "Chemaclass" <Chemaclass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phel: 0.13.0 -> 0.16.0
Date: Fri, 24 May 2024 20:16:48 +0000
Message-ID: <314348.c2130293966@nixpkgs.nixlore.dev>
In-Reply-To: <314348@nixpkgs.nixlore.dev>
References: <314348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314348#issuecomment-2130293966
X-GitHub-Login: Chemaclass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol I see this error is coming from [gacela/src/Framework/ClassResolver/Cache/AbstractPhpFileCache.php:82](https://github.com/gacela-project/gacela/blob/main/src/Framework/ClassResolver/Cache/AbstractPhpFileCache.php#L82)
Some more context: this code makes sure it creates the directory where the gacela cache file are stores
```php
private function getAbsoluteCacheFilename(): string
{
    if (!is_dir($this->cacheDir)
        && !mkdir($concurrentDirectory = $this->cacheDir, 0777, true)
        && !is_dir($concurrentDirectory)
    ) {
        throw new RuntimeException(sprintf('Directory "%s" was not created', $concurrentDirectory));
    }

    return $this->cacheDir . DIRECTORY_SEPARATOR . $this->getCacheFilename();
}
```
And this is an example of how these cache files looks like (there are 2: one for gacela-class-names and gacela-custom-services). This is important to speed up the class resolver from the different modules based on [gacela](https://gacela-project.com/docs/bootstrap/#file-cache).
https://github.com/NixOS/nixpkgs/assets/5256287/ad7f5d4d-ab28-4dfe-8b69-8d8cb0a9aabe

 So, this exception says that the cache directory `/nix/store/m2ajihm61qrwc28c8f4zzzkf1m0ymq95-phel-0.14.0/share/php/phel/bin/data/.cache` was not created 🤔
