From: "armadilloT" <armadilloT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kraken2: init at 2.1.5
Date: Tue, 06 May 2025 01:40:40 +0000
Message-ID: <402555.c2852987660@nixpkgs.nixlore.dev>
In-Reply-To: <402555@nixpkgs.nixlore.dev>
References: <402555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402555#issuecomment-2852987660
X-GitHub-Login: armadilloT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > `$out/bin` is full of a bunch of random scripts that shouldn't be included
> > > ```
> > > 16S_gg_installation.sh       build_kraken2_db.sh          download_genomic_library.sh  kraken2                      mask_low_complexity.sh
> > > 16S_rdp_installation.sh      build_rdp_taxonomy.pl        download_taxonomy.sh         kraken2-build                rsync_from_ncbi.pl
> > > 16S_silva_installation.sh    build_silva_taxonomy.pl      dump_table                   kraken2-inspect              scan_fasta_file.pl
> > > add_to_library.sh            classify                     estimate_capacity            lookup_accession_numbers     standard_installation.sh
> > > build_db                     clean_db.sh                  k2                           lookup_accession_numbers.pl
> > > build_gg_taxonomy.pl         cp_into_tempfile.pl          k2mask                       make_seqid2taxid_map.pl
> > > ```
> > 
> > 
> > the scripts aren't random, they are called as subroutines throughout kraken2, kraken2-build and kraken2-inspect, which are all required for kraken2 to function.
> > k2 is the exception here. its an WIP python analogue to the shell and perl files. havent included python for buildInputs as kraken2, kraken2-build and kraken2-inspect are used almost exclusively in dependent software.
> 
> they shouldn't be in `$out/bin`, they will all get added to the user's path which will clutter it (and have scripts not meant to be called directly in the path doesn't make much sense).

understood.
