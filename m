From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo7: 7.1.1 -> 7.2
Date: Thu, 24 Apr 2025 11:11:01 +0000
Message-ID: <368000.c2827229225@nixpkgs.nixlore.dev>
In-Reply-To: <368000@nixpkgs.nixlore.dev>
References: <368000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368000#issuecomment-2827229225
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plenty of errors like this:
```
FAIL: test_scripts/formatting_documentlanguage_cmdline.sh
=========================================================

D: formatting/diffs/documentlanguage_cmdline.diff (printed below)
diff -a -u -r ./formatting/res_parser/documentlanguage_cmdline/documentlanguage.2 formatting/out_parser/documentlanguage_cmdline/documentlanguage.2
--- ./formatting/res_parser/documentlanguage_cmdline/documentlanguage.2	2024-12-10 17:42:12.000000000 +0000
+++ formatting/out_parser/documentlanguage_cmdline/documentlanguage.2	2025-04-24 11:08:14.250550440 +0000
@@ -0,0 +1,3 @@
+locale: Cannot set LC_CTYPE to default locale: No such file or directory
+locale: Cannot set LC_MESSAGES to default locale: No such file or directory
+locale: Cannot set LC_COLLATE to default locale: No such file or directory
diff -a -u -r ./formatting/res_parser/documentlanguage_cmdline/documentlanguage.html formatting/out_parser/documentlanguage_cmdline/documentlanguage.html
--- ./formatting/res_parser/documentlanguage_cmdline/documentlanguage.html	2024-12-10 17:42:12.000000000 +0000
+++ formatting/out_parser/documentlanguage_cmdline/documentlanguage.html	2025-04-24 11:08:14.232550021 +0000
@@ -89,7 +89,7 @@
 <tr><td></td><th class="entries-header-printindex">Entr&eacute;e d&rsquo;index</th><th class="sections-header-printindex">Section</th></tr>
 <tr><td colspan="3"><hr></td></tr>
 <tr><th id="Chapter_fn_letter-N">N</th></tr>
-<tr><td></td><td class="printindex-index-entry"><a href="#index-name-on-class"><code>name de class</code></a></td><td class="printindex-index-section"><a href="#chapter">1 Chapter</a></td></tr>
+<tr><td></td><td class="printindex-index-entry"><a href="#index-name-on-class"><code>name on class</code></a></td><td class="printindex-index-section"><a href="#chapter">1 Chapter</a></td></tr>
 <tr><td colspan="3"><hr></td></tr>
 </table>
 </div>
```
Seems like the tests need a `de` locale?

Edit: Or maybe rather a french locale, because the expected "name de class" is french. "de" threw me off here :D
