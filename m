From: "tani" <tani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: acl2
Date: Sat, 05 Oct 2024 11:55:42 +0000
Message-ID: <346392.c2395031782@nixpkgs.nixlore.dev>
In-Reply-To: <346392@nixpkgs.nixlore.dev>
References: <346392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346392#issuecomment-2395031782
X-GitHub-Login: tani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dear @kini and @7c6f434c

1. I appreciate the maintenance of this recipe and support Kini's goal of solving the build failure.
2. I initially proposed two solutions, but Kini's idea to backport patches to ACL2 was successful and resolved the build issue.
3. The reason for the delay in reporting is due to the long time it took to verify the build in a powerful computing environment.
4. I have no objection to integrating the patch, and I would like to discuss how ACL2 can be used more easily via Nix.
5. While the basic ACL2 installation is quick, the full build takes 6 hours, raising concerns about unnecessary installation steps.
6. I propose separating ACL2 into different versions, like acl2-minimal, acl2-basic, and acl2-full, for better user experience.
7. If we adopt Kini's idea of installing acl2-minimal and manually installing books, modifications to the current system are needed, and I’m willing to help.
8. Depending on the maintainers' decision, we can close the issue after merging the patch and continue discussions elsewhere.
9. As an OSS volunteer, I am committed to contributing to Nix through patches and experiments.

---

Thank you for your responses. First, I would like to express my gratitude for maintaining this recipe. I have been following the discussion, and I completely agree with Kini’s ultimate goal of solving the build failure as our top priority. As a user who wants to use this package with Nix, I am actively participating with that desire in mind.

To achieve this goal, I made two suggestions at the beginning of the issue: either splitting the package into a buildable subset or shrinking the recipe. Then, Kini suggested an excellent approach—to backport patches to ACL2 itself. I found Kini’s suggestion very reasonable, so I investigated this further and successfully created the patch. I am pleased to report that we have resolved the build issue. For now, incorporating this patch should be sufficient to consider the issue resolved. Thank you for your suggestion.

Now, after the good news, I must share some bad news—the reason for the delay in my report. While I completed the patch quickly, to confirm that the build works locally, I needed to acquire a powerful computing environment (16 CPUs, 60GB of RAM) and set up a fresh Nix environment on that machine to verify the build. It took more than 6 hours (with 16 CPUs) to complete the installation of this package.
```
gitpod /workspace/acl2-playground (main) $ time nix develop -c 'hello'
warning: Git tree '/workspace/acl2-playground' is dirty
warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
warning: Ignoring setting 'impure-env' because experimental feature 'configurable-impure-env' is not enabled
[1/4/6 built, 32 copied (1360.1/1360.2 MiB), 255.7 MiB DL] building acl2-8.5 
Hello, world!

real    386m49.024s
user    1589m23.423s
sys     768m53.003s
```
I have no objection to integrating the patch and releasing it as is, as my goal is to use ACL2. From here, I would like to engage in a constructive discussion on how ACL2 users can easily use it via Nix.

As shown below, if you install the basic version, it can be installed with a 8-minute certification phase. Since the certification phase does not run every time, we cannot generally say that the long installation time is an issue. But what about the 6-hour installation time?
```
gitpod /workspace/acl2-playground (main) $ time nix develop -c 'hello'
warning: Git tree '/workspace/acl2-playground' is dirty
warning: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
warning: Ignoring setting 'impure-env' because experimental feature 'configurable-impure-env' is not enabled
Hello, world!

real    8m32.702s
user    21m50.783s
sys     8m25.425s
```
Additionally, ACL2’s codebase includes the following statement:
```
# basic is the default set of books to build, in the sense that "make"
# is equivalent to "make basic". Note that instructions on the
# installation page recommend "make basic". The quicklisp books are
# avoided here, since otherwise the first impression of ACL2 could be
# frustration over issues with installing OpenSSL, as may be necessary
# when certifying Quicklisp books. Thus we include only subsets of
# the xdoc and tools targets.
.PHONY: basic
```
Furthermore, the full build (not basic) includes proof code from past ACL2-related conferences (in the workshop/ directory). This is no longer just a library, but includes records from past workshops. Should users really need to run their machines for 6 hours on the first installation to build all of this? The standard ACL2 build takes 8 minutes, so why should we execute all of this?

If I were to create the ACL2 package like Kini and submit it here, I would understand the caution of making "all" an option. So, I’m not criticizing past choices, but rather, I’d like to discuss how we can make it more user-friendly. One idea is to separate ACL2 into something like acl2-minimal, acl2-basic, and acl2-full, as other distributions like Texlive have done. Or, we could allow users to select options for ACL2 during installation.

The method proposed by Kini—installing acl2-minimal and letting users manually install the books—is theoretically possible. However, since the current version has hooks that delete all the books during post-installation, if we adopt that idea, we will need to modify acl2-minimal. If that happens, I’m willing to help edit the code and assist with maintenance. Please allow me to do so.

First of all, I am grateful that I could improve ACL2 by writing a patch and getting it to work.

Depending on the maintainers’ decision, it’s also fine to close the issue here after merging the patch and continue the discussion in a separate issue. I leave it to your discretion.

Lastly, I am neither a developer of ACL2 itself nor a Nix maintainer. However, as an OSS volunteer, I am willing to put in the work, write patches, and spend time experimenting to improve Nix.

Patch for ACL2 (click here)
```diff
diff --git a/books/quicklisp/base.lisp b/books/quicklisp/base.lisp
index 0e0f957b1f..4e47fabdcc 100644
--- a/books/quicklisp/base.lisp
+++ b/books/quicklisp/base.lisp
@@ -51,9 +51,13 @@
    ;; reason to want the Quicklisp files to live somewhere other than your ACL2
    ;; books directory.
    (getenv$ "QUICKLISP_ASDF_HOME" state)
-   (let ((dir (if err
-                  (er hard? 'getenv$ "getenv failed")
-                (or override-dir (cbd)))))
+   (let* ((dir (if err
+                   (er hard? 'getenv$ "getenv failed")
+                 (or override-dir (cbd))))
+          (dir-last (- (length dir) 1))
+          (dir (if (eql #\/ (char dir dir-last))
+                   (subseq dir 0 dir-last)
+                   dir)))
      (progn$
       (setenv$ "XDG_CONFIG_HOME" (concatenate 'string dir "/asdf-home/config"))
       (setenv$ "XDG_DATA_HOME"   (concatenate 'string dir "/asdf-home/data"))
diff --git a/books/quicklisp/bundle/local-projects/fastnumio/read-hex.lisp b/books/quicklisp/bundle/local-projects/fastnumio/read-hex.lisp
index bf0355e3b9..b7d1712d62 100644
--- a/books/quicklisp/bundle/local-projects/fastnumio/read-hex.lisp
+++ b/books/quicklisp/bundle/local-projects/fastnumio/read-hex.lisp
@@ -315,9 +315,13 @@
   (assert (equal (sb-bignum::%bignum-ref (1- (expt 2 80)) 0) (1- (expt 2 64))))
   (assert (equal (sb-bignum::%bignum-ref (1- (expt 2 80)) 1) (1- (expt 2 16))))
   (assert (typep (1- (expt 2 64)) 'sb-bignum::bignum-element-type))
+
+  (defun high32-bits (i)
+    (ldb (byte 32 32) i))
+  
   (let* ((x      #xfeedf00ddeadd00ddeadbeef99998888)
          (digit  (sb-bignum::%bignum-ref x 0))
-         (high32 (sb-bignum::%digit-logical-shift-right digit 32))
+         (high32 (high32-bits digit))
          (low32  (logand digit #xFFFFFFFF)))
     (assert (typep high32 'fixnum))
     (assert (typep low32 'fixnum))
@@ -418,7 +422,7 @@
 ;          (format t "got high = #x~x, end is now ~d~%" high32 end)
 ;          (format t "Installing chunk ~d <-- #x~x,#x~x~%" u64pos high32 low32)
           (setf (sb-bignum::%bignum-ref ans u64pos)
-                (logior (sb-bignum::%ashl high32 32)
+                (logior (ash high32 32)
                         low32))
           (incf u64pos))
 
diff --git a/books/quicklisp/bundle/local-projects/fastnumio/write-hex.lisp b/books/quicklisp/bundle/local-projects/fastnumio/write-hex.lisp
index abbe3e60c7..15903a43a4 100644
--- a/books/quicklisp/bundle/local-projects/fastnumio/write-hex.lisp
+++ b/books/quicklisp/bundle/local-projects/fastnumio/write-hex.lisp
@@ -27,6 +27,9 @@
 ;   DEALINGS IN THE SOFTWARE.
 ;
 ; Original author: Jared Davis <jared@centtech.com>
+;
+; Modifications by Stephen Westfold <westfold@kestrel.edu> to work with sbcl ARM64
+; and improved efficiency with sbcl x86-64
 
 (in-package "FASTNUMIO")
 
@@ -375,7 +378,83 @@
     ;; we want to print and POS says how many we need.  So write them.
     (write-string arr stream)))
 
+;; Versions that are more efficient for 64 bit machines
+;; These need to be inline to avoid unnecessary boxing of 64-bit words to bignums
+(declaim (inline write-hex-u64-without-leading-zeroes))
+(defun write-hex-u64-without-leading-zeroes (val stream)
+  ;; Completely portable.
+  (declare (type (unsigned-byte 64) val))
+  (if (eql val 0)
+      (write-char #\0 stream)
+    (let ((pos    1) ;; **see below
+          (shift -60)
+          (nibble 0)
+          (arr (make-array 16 :element-type 'character)))
+      (declare (type string arr)
+               (dynamic-extent arr)
+               (type (unsigned-byte 64) pos)
+               (type fixnum             shift)
+               (type (unsigned-byte 4)  nibble))
+      ;; Skip past any leading zeroes.  Note that we already checked for the
+      ;; all-zero case above, so we know a nonzero digit exists and that we
+      ;; will eventually exit the loop.
+      (loop do
+            (setq nibble
+                  (the (unsigned-byte 4)
+                       (logand #xF (the (unsigned-byte 64)
+                                        (ash (the (unsigned-byte 64) val)
+                                             (the (integer -60 0) shift))))))
+            (incf shift 4)
+            (unless (eql nibble 0)
+              (loop-finish)))
+      ;; At this point we know we are standing at a nonzero digit and that
+      ;; its value is already in nibble.  Install its value into the array.
+      (setf (schar arr 0) (hex-digit-to-char nibble))
+      ;; ** above we initialized pos to 1, so we don't need to increment
+      ;; it here.  Shift has also already been incremented.
+      (loop do
+            (when (> shift 0)
+              (loop-finish))
+            (setq nibble
+                  (the (unsigned-byte 4)
+                       (logand #xF (the (unsigned-byte 64)
+                                        (ash (the (unsigned-byte 64) val)
+                                             (the (integer -60 0) shift))))))
+            (setf (schar arr pos) (hex-digit-to-char nibble))
+            (incf pos)
+            (incf shift 4))
+      ;; At the end of all of this, the array is populated with the digits
+      ;; we want to print and POS says how many we need.  So write them.
+      (write-string arr stream :end pos)))
+  stream)
 
+(declaim (inline write-hex-u64-with-leading-zeroes))
+(defun write-hex-u64-with-leading-zeroes (val stream)
+  ;; Completely portable.
+  (declare (type (unsigned-byte 64) val))
+  (let ((pos    0)
+        (shift -60)
+        (nibble 0)
+        (arr (make-array 16 :element-type 'character)))
+    (declare (type string arr)
+             (dynamic-extent arr)
+             (type fixnum pos)
+             (type fixnum shift)
+             (type (unsigned-byte 4) nibble))
+    (loop do
+          (when (> shift 0)
+            (loop-finish))
+          (setq nibble
+                (the (unsigned-byte 4)
+                     (logand #xF (the (unsigned-byte 64)
+                                      (ash (the (unsigned-byte 64) val)
+                                           (the (integer -60 0) shift))))))
+          (incf shift 4)
+          (setf (schar arr pos) (hex-digit-to-char nibble))
+          (incf pos))
+    ;; At the end of all of this, the array is populated with the digits
+    ;; we want to print and POS says how many we need.  So write them.
+    (write-string arr stream)))
 
 ; CCL specific bignum printing.
 ;
@@ -426,7 +505,6 @@
               (setq chunk (ccl::uvref val pos))
               (write-hex-u32-with-leading-zeroes chunk stream))))))
 
-
 ; SBCL specific bignum printing.
 ;
 ; Note: SBCL on Linux X86-64 represents bignums as vectors of 64-bit 'digits',
@@ -443,10 +521,22 @@
   (assert (equal (sb-bignum::%bignum-ref (1- (expt 2 80)) 1) (1- (expt 2 16))))
   (assert (typep (1- (expt 2 64)) 'sb-bignum::bignum-element-type))
 
+  ;; (declaim (inline digit-logical-shift-right))
+  ;; (defun digit-logical-shift-right (digit sh)
+  ;;   (sb-bignum::%digit-logical-shift-right digit sh))
+
+  (declaim (inline high32-bits))
+  (defun high32-bits (i)
+    (ldb (byte 32 32) i))
+
+  (declaim (inline low32-bits))
+  (defun low32-bits (i)
+    (ldb (byte 32 0) i))
+
   (let* ((x      #xfeedf00ddeadd00ddeadbeef99998888)
          (digit  (sb-bignum::%bignum-ref x 0))
-         (high32 (sb-bignum::%digit-logical-shift-right digit 32))
-         (low32  (logand digit #xFFFFFFFF)))
+         (high32 (high32-bits digit))
+         (low32  (low32-bits digit)))
     (assert (typep high32 'fixnum))
     (assert (typep low32 'fixnum))
     (assert (typep high32 '(unsigned-byte 32)))
@@ -541,30 +631,36 @@
   ;; good enough to let SBCL's compiler realize that it doesn't need to create
   ;; a bignum for the digit.
 
-  (declaim (inline write-nth-hex-bignum-digit-with-leading-zeroes))
-  (defun write-nth-hex-bignum-digit-with-leading-zeroes (n val stream)
-    (let ((high32 (sb-bignum::%digit-logical-shift-right (sb-bignum::%bignum-ref val n) 32))
-          (low32  (logand (sb-bignum::%bignum-ref val n) #xFFFFFFFF)))
-      (declare (type (unsigned-byte 32) high32 low32))
-      (write-hex-u32-with-leading-zeroes high32 stream)
-      (write-hex-u32-with-leading-zeroes low32 stream)))
-
-  (declaim (inline write-nth-hex-bignum-digit-without-leading-zeroes))
-  (defun write-nth-hex-bignum-digit-without-leading-zeroes (n val stream)
-    ;; If digit is nonzero, we print it and return T.
-    ;; If digit is zero,    we do not print anything and return NIL.
-    (let* ((high32 (sb-bignum::%digit-logical-shift-right (sb-bignum::%bignum-ref val n) 32))
-           (low32  (logand (sb-bignum::%bignum-ref val n) #xFFFFFFFF)))
-      (declare (type (unsigned-byte 32) high32 low32))
-      (if (eql high32 0)
-          (if (eql low32 0)
-              nil
-            (progn (write-hex-u32-without-leading-zeroes low32 stream)
-                   t))
-        (progn
-          (write-hex-u32-without-leading-zeroes high32 stream)
-          (write-hex-u32-with-leading-zeroes    low32 stream)
-          t))))
+  ;; sjw: I obviated the need for these by introducing write-hex-u64-without-leading-zeroes
+  ;; and write-hex-u64-with-leading-zeroes which allow the extra step of splitting into high
+  ;; and low to be avoided. Declaring these be inline avoids the creation of ephemeral bignums.
+
+  
+  ;; (declaim (inline write-nth-hex-bignum-digit-with-leading-zeroes))
+  ;; (defun write-nth-hex-bignum-digit-with-leading-zeroes (n val stream)
+  ;;   (let ((high32 (high32-bits (sb-bignum::%bignum-ref val n)))
+  ;;         (low32  (low32-bits (sb-bignum::%bignum-ref val n))))
+  ;;     (declare (type (unsigned-byte 32) high32 low32))
+  ;;     (write-hex-u32-with-leading-zeroes high32 stream)
+  ;;     (write-hex-u32-with-leading-zeroes low32 stream)))
+
+  ;; (declaim (inline write-nth-hex-bignum-digit-without-leading-zeroes))
+  ;; (defun write-nth-hex-bignum-digit-without-leading-zeroes (n val stream)
+  ;;   ;; If digit is nonzero, we print it and return T.
+  ;;   ;; If digit is zero,    we do not print anything and return NIL.
+  ;;   (let* ((high32 (high32-bits (sb-bignum::%bignum-ref val n)))
+  ;;          (low32  (low32-bits (sb-bignum::%bignum-ref val n))))
+  ;;     (declare (type (unsigned-byte 32)
+  ;;                    high32 low32))
+  ;;     (if (eql high32 0)
+  ;;         (if (eql low32 0)
+  ;;             nil
+  ;;           (progn (write-hex-u32-without-leading-zeroes low32 stream)
+  ;;                  t))
+  ;;       (progn
+  ;;         (write-hex-u32-without-leading-zeroes high32 stream)
+  ;;         (write-hex-u32-with-leading-zeroes    low32 stream)
+  ;;         t))))
 
   ;; Main bignum printing loop...
 
@@ -582,10 +678,12 @@
       ;; chunks and don't print them.
       (loop do
             (decf pos)
-            (when (write-nth-hex-bignum-digit-without-leading-zeroes pos val stream)
-              ;; Printed something, so subsequent chunks must be printed with
-              ;; zeroes enabled.
-              (loop-finish)))
+            (if (eql (sb-bignum::%bignum-ref val pos) 0)
+                nil
+              (progn (write-hex-u64-without-leading-zeroes (sb-bignum::%bignum-ref val pos) stream)
+                     ;; Printed something, so subsequent chunks must be printed with
+                     ;; zeroes enabled.
+                     (loop-finish))))
 
       ;; We have printed at least one chunk, skipping leading zeroes, so we
       ;; need to print the remaining chunks in full.
@@ -593,7 +691,7 @@
             (decf pos)
             (when (< pos 0)
               (loop-finish))
-            (write-nth-hex-bignum-digit-with-leading-zeroes pos val stream)))))
+            (write-hex-u64-with-leading-zeroes (sb-bignum::%bignum-ref val pos) stream)))))
 
 
 ; Wrap up:
```
