From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 13 Jul 2024 12:45:20 +0000
Message-ID: <307880.rc1676820971@nixpkgs.nixlore.dev>
In-Reply-To: <307880.patch.f02b50ba18e5@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.patch.f02b50ba18e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1676820971
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/0006-Add-libcd_is_blob_a_linker_signature-implementation.patch b/pkgs/by-name/ld/ld64/0006-Add-libcd_is_blob_a_linker_signature-implementation.patch
> @@ -0,0 +1,113 @@
> [...]
> ++        return false;
> ++    }
> ++}
> ++
> ++static inline const uint8_t* find_code_directory(const uint8_t* data, size_t size) {
> ++    const uint8_t* index_ptr = data + offsetof(CS_SuperBlob, index);
> ++
> ++    // There also needs to space for the actual blobs, but there must be at least enough space

```suggestion
+    // There also needs to be space for the actual blobs, but there must be at least enough space
```
