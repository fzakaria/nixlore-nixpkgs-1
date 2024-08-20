From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [enhancement] New category for sourceProvenance: machineGenerated
Date: Tue, 20 Aug 2024 01:07:57 +0000
Message-ID: <335487.c2297774766@nixpkgs.nixlore.dev>
In-Reply-To: <335487@nixpkgs.nixlore.dev>
References: <335487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335487#issuecomment-2297774766
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I believe binaryBytecode is precisely applied for cases like JVM, in which the code is a soup of bytes to be read by a virtual machine not corresponding to a real world computer. 
In this sense, strangely, binary files to be executed by [MMIX from Knuth](https://mmix.cs.hm.edu/) are binaryBytecode (since no one is crazy enough to implement it).

On the other hand, files from IOCCC are fromSource regardless their (lack of) readability.

Splitting this in two categories, {readable,unreadable}MachineGenerated is a good idea?

Further, there is at least one good reason to have the `machineGenerated` class: the Bootstrappable Project does not like machine-generated code like Haskell-to-C.
