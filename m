From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [KDE] Dolphin-mounted remote filesystems not accessible from many applications
Date: Tue, 04 Feb 2025 10:07:32 +0000
Message-ID: <379307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379307
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When accessing a remote filesystem in Dolphin (eg. over SFTP or SMB), it appears to 'mount' the filesystem using KIO, which only makes it available to applications that explicitly support KIO. This includes most KDE applications but excludes most other applications.

The practical result of this is that, when browsing a remote filesystem and trying to open a file, the vast majority of applications will not be able to do so, and so KIO transparently copies the file to a local temporary path - which a) does not scale to large files at all, especially on slower connections, b) still often breaks because *auxiliary* files do not get copied, only the specifically opened one, and c) creates a terrible user experience because any save action needs to be confirmed an additional time before the change is copied back.

After looking into this issue today, I've found that there's a tool called `kio-fuse`, which is already packaged in NixOS, which resolves this issue entirely by detecting these cases and instead of copying the file, automatically generating a FUSE mount for whatever filesystem is accessed, thereby making the resource locally accessible to *any* application.

Should we perhaps be enabling `kio-fuse` by default when the user is running a KDE environment, so that the out-of-the-box user experience in opening files Just Works?

cc @K900, as I believe you mostly deal with the KDE stuff.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379307
