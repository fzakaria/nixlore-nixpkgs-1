From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunistring: 1.2 -> 1.3
Date: Wed, 11 Dec 2024 06:30:52 +0000
Message-ID: <349697.c2533749718@nixpkgs.nixlore.dev>
In-Reply-To: <349697@nixpkgs.nixlore.dev>
References: <349697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349697#issuecomment-2533749718
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There were not that many changes between 1.2 and 1.3: https://git.savannah.gnu.org/gitweb/?p=libunistring.git;a=shortlog . It's probably `autotools` changes or `gnulib` changes.

it is a change in `gnulib-m4/iconv.m4`

```
|   /* Test against macOS 14.4 bug: Failures are not distinguishable from
|      successful returns.
|      POSIX:2018 says: "The iconv() function shall ... return the number of
|      non-identical conversions performed."
|      But here, the conversion always does transliteration (the suffixes
|      "//TRANSLIT" and "//IGNORE" have no effect, nor does iconvctl()) and
|      does not report when it does a non-identical conversion.  */
|   {
|     iconv_t cd_utf8_to_88591 = iconv_open ("ISO-8859-1", "UTF-8");
|     if (cd_utf8_to_88591 != (iconv_t)(-1))
|       {
|         static ICONV_CONST char input[] = "\305\202"; /* LATIN SMALL LETTER L WITH STROKE */
|         char buf[10];
|         ICONV_CONST char *inptr = input;
|         size_t inbytesleft = strlen (input);
|         char *outptr = buf;
|         size_t outbytesleft = sizeof (buf);
|         size_t res = iconv (cd_utf8_to_88591,
|                             &inptr, &inbytesleft,
|                             &outptr, &outbytesleft);
|         /* Here:
|            With glibc, GNU libiconv (including macOS up to 13): res == (size_t)-1, errno == EILSEQ.
|            With musl libc, NetBSD 10, Solaris 11: res == 1.
|            With macOS 14.4: res == 0, output is "l".  */
|         if (res == 0)
|           result |= 2;
|         iconv_close (cd_utf8_to_88591);
|       }
|   }
```
