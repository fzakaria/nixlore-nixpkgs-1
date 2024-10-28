From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mydumper: 0.14.1-1 -> 0.16.9-1
Date: Mon, 28 Oct 2024 10:50:27 +0000
Message-ID: <325566.c2441241472@nixpkgs.nixlore.dev>
In-Reply-To: <325566@nixpkgs.nixlore.dev>
References: <325566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325566#issuecomment-2441241472
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a build error again:
```
error: builder for '/nix/store/ryf4g236bpl9nxn8l0gnsnigwf45jkzf-mydumper-0.16.7-5.drv' failed with exit code 2;
       last 25 log lines:
       > [ 77%] Building C object CMakeFiles/myloader.dir/src/myloader_worker_schema.c.o
       > [ 79%] Building C object CMakeFiles/mydumper.dir/src/mydumper_arguments.c.o
       > [ 81%] Building HTML documentation with Sphinx
       > [ 83%] Building C object CMakeFiles/myloader.dir/src/myloader_worker_loader.c.o
       > [ 84%] Building C object CMakeFiles/mydumper.dir/src/common_options.c.o
       > [ 86%] Building C object CMakeFiles/mydumper.dir/src/mydumper_char_chunks.c.o
       > [ 88%] Building C object CMakeFiles/mydumper.dir/src/mydumper_integer_chunks.c.o
       > [ 90%] Building C object CMakeFiles/myloader.dir/src/myloader_worker_post.c.o
       > [ 92%] Building C object CMakeFiles/mydumper.dir/src/mydumper_partition_chunks.c.o
       > [ 94%] Building C object CMakeFiles/mydumper.dir/src/mydumper_file_handler.c.o
       > [ 96%] Linking C executable myloader
       > [ 96%] Built target myloader
       > /build/source/src/mydumper_write.c: In function 'write_result_into_file':
       > /build/source/src/mydumper_write.c:703:17: error: 'write_column_into_string' may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Werror=maybe-uninitialized8;;]
       >   703 |                 write_row_into_string(conn, dbt, row, fields, lengths, num_fields, escaped, statement_row, write_column_into_string);
       >       |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/source/src/mydumper_write.c:637:10: note: 'write_column_into_string' was declared here
       >   637 |   void (*write_column_into_string)(MYSQL *, gchar **, MYSQL_FIELD , gulong ,GString *, GString *, struct function_pointer * );
       >       |          ^~~~~~~~~~~~~~~~~~~~~~~~
       > cc1: all warnings being treated as errors
       > make[2]: *** [CMakeFiles/mydumper.dir/build.make:342: CMakeFiles/mydumper.dir/src/mydumper_write.c.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:108: CMakeFiles/mydumper.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > [ 96%] Built target doc_html
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/ryf4g236bpl9nxn8l0gnsnigwf45jkzf-mydumper-0.16.7-5.drv'.
```
