From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apptainer: unbreak --nv (userns+nvliblist.conf variant)
Date: Thu, 11 Jan 2024 00:55:05 +0000
Message-ID: <280076.rc1448159212@nixpkgs.nixlore.dev>
In-Reply-To: <280076.patch.562dd639328c@nixpkgs.nixlore.dev>
References: <280076@nixpkgs.nixlore.dev> <280076.patch.562dd639328c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280076#discussion_r1448159212
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/apptainer/0001-ldCache-patch-for-driverLink.patch b/pkgs/applications/virtualization/singularity/apptainer/0001-ldCache-patch-for-driverLink.patch
> @@ -0,0 +1,84 @@
> [...]
> + 	"strings"
> +@@ -154,14 +155,49 @@ func Resolve(fileList []string) ([]string, []string, error) {
> + // lists three variants of libEGL.so.1 that are in different locations, we only
> + // report the first, highest priority, variant.
> + func ldCache() (map[string]string, error) {
> ++    driverDirs := strings.Split("@driverLink@/lib", ":")
> ++    if machine, err := elfMachine(); err == nil && machine == elf.EM_386 {
> ++        driverDirs = strings.Split("@driverLink@-32/lib", ":")

Afterthought: this is probably wrong in `pkgsi686Linux` (going to end up with `...-32-32`)
