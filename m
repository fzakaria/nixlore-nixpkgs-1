From: "peterjc" <peterjc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build Failure: `biopython`
Date: Tue, 05 Mar 2024 11:20:14 +0000
Message-ID: <292138.c1978532939@nixpkgs.nixlore.dev>
In-Reply-To: <292138@nixpkgs.nixlore.dev>
References: <292138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292138#issuecomment-1978532939
X-GitHub-Login: peterjc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per the Biopython issue linked, Debian sid is failing in the same way. Specifically, converting two annotated sequence files (one in EMBL format, one in Genbank format) into SeqXML format and then attempting to read this XML file back fails. Narrower tests from that issue:

```
$ python -c "from Bio import SeqIO; SeqIO.convert('Tests/EMBL/SC10H5.embl', 'embl', 'check_me.xml', 'seqxml')"
$ md5sum check_me.xml
12e128f5a5449a076d790be5c624d9e4  check_me.xml
```

File expected is here (with .txt added to the filename): [check_me.xml.txt](https://github.com/NixOS/nixpkgs/files/14494416/check_me.xml.txt)

This seems to fail (but shouldn't):

```
$ python -c "from Bio import SeqIO; print(SeqIO.read('check_me.xml', 'seqxml').id)"
AL031232
```

This appears to be something breaking via the XML SAX expat parser. Can you see anything relevant which has changed on your platform to help narrow this down?
