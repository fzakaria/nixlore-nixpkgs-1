From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reduce bundled dependencies of librime
Date: Mon, 19 Feb 2024 10:50:56 +0000
Message-ID: <289883.c1952188673@nixpkgs.nixlore.dev>
In-Reply-To: <289883@nixpkgs.nixlore.dev>
References: <289883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289883#issuecomment-1952188673
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darts-clone is modified by librime itself, which isn't the original one.

here is the diff
```
65c65
<   // label() returns the label associated with the unit. Note that a leaf unit
---
>   // label() returns the label associted with the unit. Note that a leaf unit
348a349,354
>   size /= unit_size();
>   if (size < 256 || (size & 0xFF) != 0) {
>     std::fclose(file);
>     return -1;
>   }
>
354c360,377
<   size /= unit_size();
---
>   unit_type units[256];
>   if (std::fread(units, unit_size(), 256, file) != 256) {
>     std::fclose(file);
>     return -1;
>   }
>
>   if (units[0].label() != '\0' || units[0].has_leaf() ||
>       units[0].offset() == 0 || units[0].offset() >= 512) {
>     std::fclose(file);
>     return -1;
>   }
>   for (id_type i = 1; i < 256; ++i) {
>     if (units[i].label() <= 0xFF && units[i].offset() >= size) {
>       std::fclose(file);
>       return -1;
>     }
>   }
>
357a381,383
>     for (id_type i = 0; i < 256; ++i) {
>       buf[i] = units[i];
>     }
363,366c389,394
<   if (std::fread(buf, unit_size(), size, file) != size) {
<     std::fclose(file);
<     delete[] buf;
<     return -1;
---
>   if (size > 256) {
>     if (std::fread(buf + 256, unit_size(), size - 256, file) != size - 256) {
>       std::fclose(file);
>       delete[] buf;
>       return -1;
>     }
380c408
<     const char *mode, std::size_t) const {
---
>     const char *mode, std::size_t offset) const {
395a424,428
>
>   if (std::fseek(file, offset, SEEK_SET) != 0) {
>     std::fclose(file);
>     return -1;
>   }
```
