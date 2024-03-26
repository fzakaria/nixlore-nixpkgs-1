From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-user-dir man page missing XDG user dir names
Date: Tue, 26 Mar 2024 11:51:12 +0000
Message-ID: <299081.c2020216907@nixpkgs.nixlore.dev>
In-Reply-To: <299081@nixpkgs.nixlore.dev>
References: <299081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299081#issuecomment-2020216907
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has nothing to do with any "parser". Arch for example correctly puts each macro on its own line.
```
$ gzip -d /usr/share/man/man1/xdg-user-dir.1.gz -c | bat -r 40:43 -p
This command expects the name of an XDG user dir as argument\&. The possible names are:
.RS 4
DESKTOP
```
Something's borked on the DocBook XSLT side of things.

Though the stylesheet has the newlines, same as Arch:
```sh
$ bat $(nix-build '<nixpkgs>' -A docbook_xsl)/xml/xsl/docbook/manpages/lists.xsl -r 344:356 -p
```
```xml
<xsl:template match="simplelist">
  <xsl:for-each select="member">
    <xsl:text>.RS</xsl:text>
    <xsl:if test="not($list-indent = '')">
      <xsl:text> </xsl:text>
      <xsl:value-of select="$list-indent"/>
    </xsl:if>
    <xsl:text>&#10;</xsl:text>
    <xsl:apply-templates/>
    <xsl:text>&#10;</xsl:text>
    <xsl:text>.RE&#10;</xsl:text>
  </xsl:for-each>
</xsl:template>
```
so I gave up figuring out what's going on.
