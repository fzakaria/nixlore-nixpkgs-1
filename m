From: "Tom Morris" <tom@tommorris.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-generate-from-cpan: escape description quotes
Date: Sat, 17 May 2025 15:34:05 +0000
Message-ID: <408021.patch.b222b2df4c64@nixpkgs.nixlore.dev>
In-Reply-To: <408021@nixpkgs.nixlore.dev>
References: <408021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408021/commits/b222b2df4c64b2c846c3bae3663312702669197a
X-GitHub-Login: tommorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/nix-generate-from-cpan.pl | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/scripts/nix-generate-from-cpan.pl b/maintainers/scripts/nix-generate-from-cpan.pl
index 6754f79009ec..1573aec749bd 100755
--- a/maintainers/scripts/nix-generate-from-cpan.pl
+++ b/maintainers/scripts/nix-generate-from-cpan.pl
@@ -422,6 +422,7 @@ if ( defined $description ) {
     $description =~ s/\.$//;          # remove period at the end
     $description =~ s/\s*$//;
     $description =~ s/^\s*//;
+    $description =~ s/"/\\\"/g;       # escape quotes
     $description =~ s/\n+/ /;         # Replace new lines by space.
     INFO("description: $description");
 }
